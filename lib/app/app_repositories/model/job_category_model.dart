class JobCategoryModel {
  final int id;
  final String categoryName;

  JobCategoryModel({
    required this.id,
    required this.categoryName,
  });

  factory JobCategoryModel.fromJson(Map<String, dynamic> json) {
    return JobCategoryModel(
      id: json['id'],
      categoryName: json['category_name'] ?? '',
    );
  }
}
