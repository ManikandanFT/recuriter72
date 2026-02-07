import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

/// Terms & Conditions Acceptance Popup Widget
/// Shows T&C content fetched from API with Accept button
class AppCustomTermsConditionsPopup extends StatefulWidget {
  final VoidCallback? onAccepted;

  const AppCustomTermsConditionsPopup({
    super.key,
    this.onAccepted,
  });

  @override
  State<AppCustomTermsConditionsPopup> createState() =>
      _AppCustomTermsConditionsPopupState();
}

class _AppCustomTermsConditionsPopupState
    extends State<AppCustomTermsConditionsPopup> {
  bool isLoading = true;
  bool isAccepting = false;
  String? errorMessage;
  List<TermsConditionItem> termsItems = [];

  @override
  void initState() {
    super.initState();
    _fetchTermsConditions();
  }

  Future<void> _fetchTermsConditions() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await apiService.performGetRequest<TermsConditionsResponse>(
        endPoint: ApiConstants.recruiterTermsConditionsEndpoint,
        successFromJson: (data) => TermsConditionsResponse.fromJson(data),
        errorFromJson: (data) => TermsConditionsResponse.error(data),
      );

      if (response.status == 'Success' && response.data.isNotEmpty) {
        setState(() {
          termsItems = response.data;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = response.message.isNotEmpty
              ? response.message
              : 'Failed to load Terms & Conditions';
          isLoading = false;
        });
      }
    } on NoInternetException {
      setState(() {
        errorMessage = 'No internet connection. Please try again.';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'An error occurred. Please try again.';
        isLoading = false;
      });
      debugPrint('Error fetching T&C: $e');
    }
  }

  Future<void> _acceptTermsConditions() async {
    setState(() {
      isAccepting = true;
    });

    try {
      final response = await apiService.performPostRequest<AcceptTermsResponse>(
        endpoint: ApiConstants.recruiterAcceptTermsEndpoint,
        requestBody: {'accept': true},
        successFromJson: (data) => AcceptTermsResponse.fromJson(data),
        errorFromJson: (data) => AcceptTermsResponse.error(data),
      );

      if (response.isSuccess) {
        // Save acceptance status locally
        await sharedPreferencesHelper.setIsTermsAccepted(isAccepted: true);

        debugPrint('Terms & Conditions accepted successfully');

        // Close dialog and trigger callback
        Get.back();
        widget.onAccepted?.call();
      } else {
        setState(() {
          isAccepting = false;
        });
        CustomSnackBarWidget.showError(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to accept Terms & Conditions',
        );
      }
    } on NoInternetException {
      setState(() {
        isAccepting = false;
      });
      CustomSnackBarWidget.showError('No internet connection. Please try again.');
    } catch (e) {
      setState(() {
        isAccepting = false;
      });
      CustomSnackBarWidget.showError('An error occurred. Please try again.');
      debugPrint('Error accepting T&C: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade50,
              AppColors.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0, 0.15],
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: screenHeight * 0.85,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                _buildHeader(),

                // Content
                Expanded(
                  child: isLoading
                      ? _buildLoadingState()
                      : errorMessage != null
                          ? _buildErrorState()
                          : _buildContent(),
                ),

                // Accept Button
                if (!isLoading && errorMessage == null) _buildAcceptButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      child: Row(
        children: [
          const Icon(
            Icons.description_outlined,
            size: 24,
            color: AppColors.primary,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: AppCustomTextWidget(
              text: 'Terms & Conditions',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.darkGreyColor,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColors.primary,
          ),
          SizedBox(height: 16),
          AppCustomTextWidget(
            text: 'Loading Terms & Conditions...',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGreyColor,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            AppCustomTextWidget(
              text: errorMessage ?? 'An error occurred',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.darkGreyColor,
              textAlign: TextAlign.center,
              overflow: TextOverflow.visible,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchTermsConditions,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Retry',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 15),
            child: AppCustomTextWidget(
              text: 'Please read and accept our Terms & Conditions to continue using HireEzee.',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              overflow: TextOverflow.visible,
            ),
          ),
          ...termsItems.map((item) => _buildTermsSection(item)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildTermsSection(TermsConditionItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppCustomTextWidget(
            text: item.title,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 6),

          // Description
          if (item.description != null && item.description!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: AppCustomTextWidget(
                text: item.description!,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColors.text,
                overflow: TextOverflow.visible,
              ),
            ),

          // Points (bullet list)
          if (item.points.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: item.points.map((point) => _buildBulletPoint(point)).toList(),
              ),
            ),

          // Additional content (using Text widget for italic style)
          if (item.content != null && item.content!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 6),
              child: Text(
                item.content!,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.text,
                  fontStyle: FontStyle.italic,
                  fontFamily: AppFonts.urbanist,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6, right: 8),
            child: Icon(
              Icons.circle,
              size: 6,
              color: AppColors.primary,
            ),
          ),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptButton() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: isAccepting ? null : _acceptTermsConditions,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: AppColors.primary.withOpacity(0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: isAccepting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'I Agree',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 10),
          const AppCustomTextWidget(
            text: 'By tapping "I Agree", you accept our Terms & Conditions',
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
            textAlign: TextAlign.center,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}
