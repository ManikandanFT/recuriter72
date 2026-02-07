


// ========================== APPLICANT MODEL ==========================
class ApplicantModel {
  final int applicationId;
  final String currentStatus;
  final ProfileData? profile;
  final DemoClass? demoClass;
  final InterviewDetails? interviewDetails;

  ApplicantModel({
    required this.applicationId,
    required this.currentStatus,
    this.profile,
    this.demoClass,
    this.interviewDetails,
  });

/*  factory ApplicantModel.fromJson(Map<String, dynamic> json) {
    return ApplicantModel(
      applicationId: json["application_id"] ?? 0,
      currentStatus: json["current_status"] ?? "",
      profile: ProfileData.fromJson(json), // 🔥 FULL JSON PASS
        demoClass: json["demo_class"] != null
                ? DemoClass.fromJson(json["demo_class"])
                : null,
      interviewDetails: json["interview_details"] != null
          ? InterviewDetails.fromJson(json["interview_details"])
          : null,
    );
  }*/

factory ApplicantModel.fromJson(Map<String, dynamic> json) {
    return ApplicantModel(
      applicationId: json["application_id"] ?? 0,
      currentStatus: json["current_status"] ?? "",
      profile: ProfileData.fromJson(json),
      demoClass: json["demo_class"] != null
          ? DemoClass.fromJson(json["demo_class"])
          : null,
      interviewDetails: json["interview_details"] != null
          ? InterviewDetails.fromJson(json["interview_details"])
          : null,
    );
  }


}

// ========================== PROFILE DATA ==========================
class ProfileData {
  final Profile? profile;
  final Address? address;
  final Course? course;
  final String? summary;
  final List<WorkExperience> workExperience;
  final List<Education> education;
  final TeachingExperience? teachingExperience;
  final ExpectedSalary? expectedSalary;
  final List<DemoVideo> demoVideos;
  final List<String>? languages;
  final List<LanguageProficiency>? languagesProficiency;
  DemoClass? demoClass;


  ProfileData({
    this.profile,
    this.address,
    this.course,
    this.summary,
    required this.workExperience,
    required this.education,
    this.teachingExperience,
    this.expectedSalary,
    required this.demoVideos,
    this.languages,
    this.languagesProficiency,
    this.demoClass,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    // languages proficiency
    List<LanguageProficiency>? langProf;
    if (json["languages_proficiency"] is List) {
      langProf = (json["languages_proficiency"] as List)
          .map((e) => LanguageProficiency.fromJson(e))
          .toList();
    }

    // demo videos
    List<DemoVideo> videos = [];
    if (json["demo_videos"] is List) {
      videos = (json["demo_videos"] as List)
          .map((e) => DemoVideo.fromJson(e))
          .toList();
    }

    return ProfileData(
      profile: json["profile"] != null
          ? Profile.fromJson(json["profile"])
          : null,

      // address: (json["profile"] != null &&
      //     json["profile"]["address"] != null)
      //     ? Address.fromJson(json["profile"]["address"])
      //     : null,

      address: json["address"] != null
          ? Address.fromJson(json["address"])
          : null,


      course: json["course"] != null ? Course.fromJson(json["course"]) : null,
      summary: json["summary"],
      workExperience: (json["work_experience"] ?? [])
          .map<WorkExperience>((e) => WorkExperience.fromJson(e))
          .toList(),
      education: (json["education"] ?? [])
          .map<Education>((e) => Education.fromJson(e))
          .toList(),
      teachingExperience: json["teaching_experience"] != null
          ? TeachingExperience.fromJson(json["teaching_experience"])
          : null,
      expectedSalary: json["expected_salary"] != null
          ? ExpectedSalary.fromJson(json["expected_salary"])
          : null,
      demoVideos: videos,
      languagesProficiency: langProf,
      demoClass: json["demo_class"] != null
          ? DemoClass.fromJson(json["demo_class"])
          : null,
    );
  }
}

class LanguageProficiency {
  final String language;
  final String proficiency;

  LanguageProficiency({
    required this.language,
    required this.proficiency,
  });

  factory LanguageProficiency.fromJson(Map<String, dynamic> json) {
    // Handle proficiency as array of objects with "value" key
    String proficiencyStr = "";
    if (json["proficiency"] is List) {
      final profList = json["proficiency"] as List;
      proficiencyStr = profList
          .map((e) => e["value"]?.toString() ?? "")
          .where((v) => v.isNotEmpty)
          .join(", ");
    } else if (json["proficiency"] is String) {
      proficiencyStr = json["proficiency"];
    }

    return LanguageProficiency(
      language: json["language"] ?? "",
      proficiency: proficiencyStr,
    );
  }
}

// ========================== PROFILE ==========================
class Profile {
  final int id;
  final String phone;
  final String name;
  final String email;
  final String profileImg;
  final String resumePath;
  final String? resumeName;
  final String? resumeSize;
  final int profileCompleted;
  final bool isViewed;

  Profile({
    required this.id,
    required this.phone,
    required this.name,
    required this.email,
    required this.profileImg,
    required this.resumePath,
    this.resumeName,
    this.resumeSize,
    required this.profileCompleted,
    required this.isViewed,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json["id"] ?? 0,
      phone: json["phone"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      profileImg: json["profile_img"] ?? "",
      resumePath: json["resume_path"] ?? "",
      resumeName: json["resume_name"],
      resumeSize: json["resume_size"],
      profileCompleted: json["profile_completed"] ?? 0,
      isViewed: json["is_viewed"] ?? false, // <-- parse it
    );
  }
}

// ========================== ADDRESS ==========================
class Address {
  final String country;
  final String state;
  final String city;
  final String? area;
  final String pincode;
  final double? lat;
  final double? lng;

  Address({
    required this.country,
    required this.state,
    required this.city,
    this.area,
    required this.pincode,
    this.lat,
    this.lng,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      country: json["country"] ?? "",
      state: json["state"] ?? "",
      city: json["city"] ?? "",
      area: json["area"],
      pincode: json["pincode"] ?? "",
      lat: (json["lat"] != null) ? (json["lat"] as num).toDouble() : null,
      lng: (json["lng"] != null) ? (json["lng"] as num).toDouble() : null,
    );
  }
}

// ========================== COURSE ==========================
class Course {
  final String highestQualification;
  final String specialization;
  final String? teachingQualification;

  Course({
    required this.highestQualification,
    required this.specialization,
    this.teachingQualification,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      highestQualification: json["highest_qualification_level"] ?? "",
      specialization: json["specialization"] ?? "",
      teachingQualification: json["teaching_qualification"],
    );
  }
}

// ========================== WORK EXPERIENCE ==========================
class WorkExperience {
  final String jobRole;
  final String schoolName;
  final String fromMonth;
  final int fromYear;
  final String toMonth;
  final int toYear;
  final int isPresent;
  final String location;
  final String compartmentLevel;
  final String subject;
  final String description;

  WorkExperience({
    required this.jobRole,
    required this.schoolName,
    required this.fromMonth,
    required this.fromYear,
    required this.toMonth,
    required this.toYear,
    required this.isPresent,
    required this.location,
    required this.compartmentLevel,
    required this.subject,
    required this.description,
  });

  factory WorkExperience.fromJson(Map<String, dynamic> json) {
    return WorkExperience(
      jobRole: json["job_role"] ?? "",
      schoolName: json["school_name"] ?? "",
      fromMonth: json["from_month"] ?? "",
      fromYear: json["from_year"] ?? 0,
      toMonth: json["to_month"] ?? "",
      toYear: json["to_year"] ?? 0,
      isPresent: json["is_present"] ?? 0,
      location: json["location"] ?? "",
      compartmentLevel: json["compartment_level"] ?? "",
      subject: json["subject"] ?? "",
      description: json["description"] ?? "",
    );
  }
}

// ========================== EDUCATION ==========================
class Education {
  final String degree;
  final String specialization;
  final String collegeName;
  final int? fromYear;
  final String? fromMonth;
  final int? toYear;
  final String? toMonth;
  final String? location;
  final String? description;

  Education({
    required this.degree,
    required this.specialization,
    required this.collegeName,
    this.fromYear,
    this.fromMonth,
    this.toYear,
    this.toMonth,
    this.location,
    this.description,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json["degree"] ?? "",
      specialization: json["specialization"] ?? "",
      collegeName: json["college_name"] ?? "",
      fromYear: json["from_year"],
      fromMonth: json["from_month"],
      toYear: json["to_year"],
      toMonth: json["to_month"],
      location: json["location"],
      description: json["description"],
    );
  }
}

// ========================== TEACHING EXPERIENCE ==========================
class TeachingExperience {
  final String degree;
  final String specialization;
  final String collegeName;
  final int? fromYear;
  final String? fromMonth;
  final int? toYear;
  final String? toMonth;
  final String? location;
  final String? description;

  TeachingExperience({
    required this.degree,
    required this.specialization,
    required this.collegeName,
    this.fromYear,
    this.fromMonth,
    this.toYear,
    this.toMonth,
    this.location,
    this.description,
  });

  factory TeachingExperience.fromJson(Map<String, dynamic> json) {
    return TeachingExperience(
      degree: json["degree"] ?? "",
      specialization: json["specialization"] ?? "",
      collegeName: json["college_name"] ?? "",
      fromYear: json["from_year"],
      fromMonth: json["from_month"],
      toYear: json["to_year"],
      toMonth: json["to_month"],
      location: json["location"],
      description: json["description"],
    );
  }
}

// ========================== EXPECTED SALARY ==========================
class ExpectedSalary {
  final String currentSalary;
  final String expectedSalary;

  ExpectedSalary({
    required this.currentSalary,
    required this.expectedSalary,
  });

  factory ExpectedSalary.fromJson(Map<String, dynamic> json) {
    return ExpectedSalary(
      currentSalary: json["current_salary"] ?? "",
      expectedSalary: json["expected_salary"] ?? "",
    );
  }
}


// class DemoVideo {
//   final String url;
//   final String name;
//   final String size;
//
//   DemoVideo({required this.url, required this.name, required this.size});
//
//   factory DemoVideo.fromJson(Map<String, dynamic> json) {
//     return DemoVideo(
//       url: json["url"] ?? "",
//       name: json["name"] ?? "",
//       size: json["size"] ?? "",
//     );
//   }
// }
//
// class DemoClass {
//   final String? classTitle;
//   final DemoVideo? demoVideo;
//   final String? message;
//
//   DemoClass({
//     this.classTitle,
//     this.demoVideo,
//     this.message,
//   });
//
//   factory DemoClass.fromJson(Map<String, dynamic> json) {
//     return DemoClass(
//       classTitle: json["class_title"],
//       demoVideo: json["demo_video"] != null
//           ? DemoVideo.fromJson(json["demo_video"])
//           : null,
//       message: json["message"],
//     );
//   }
// }


class DemoClass {
  final String? classTitle;
  final DemoVideo? demoVideo;
  final String? message;

  DemoClass({
    this.classTitle,
    this.demoVideo,
    this.message,
  });

  factory DemoClass.fromJson(Map<String, dynamic> json) {
    return DemoClass(
      classTitle: json["class_title"],
      demoVideo: json["demo_video"] != null
          ? DemoVideo.fromJson(json["demo_video"])
          : null,
      message: json["message"],
    );
  }
}

class DemoVideo {
  final String url;
  final String name;
  final String size;

  DemoVideo({required this.url, required this.name, required this.size});

  factory DemoVideo.fromJson(Map<String, dynamic> json) {
    return DemoVideo(
      url: json["url"] ?? "",
      name: json["name"] ?? "",
      size: json["size"] ?? "",
    );
  }
}


class InterviewDetails {
  final String interviewDate;
  final String interviewTime;
  final String mode;
  final String linkOrAddress;
  // In Person mode fields
  final String googleMapsLink;
  final String contactPersonName;
  final String contactPersonPhone;

  InterviewDetails({
    required this.interviewDate,
    required this.interviewTime,
    required this.mode,
    required this.linkOrAddress,
    this.googleMapsLink = "",
    this.contactPersonName = "",
    this.contactPersonPhone = "",
  });

  factory InterviewDetails.fromJson(Map<String, dynamic> json) {
    return InterviewDetails(
      interviewDate: json["interview_date"] ?? "",
      interviewTime: json["interview_time"] ?? "",
      mode: json["mode"] ?? "",
      linkOrAddress: json["link_or_address"] ?? "",
      googleMapsLink: json["google_maps_link"] ?? "",
      contactPersonName: json["contact_person_name"] ?? "",
      contactPersonPhone: json["contact_person_phone"] ?? "",
    );
  }
}
