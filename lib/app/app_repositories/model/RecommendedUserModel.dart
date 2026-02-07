// class RecommendedUserModel {
//   final int userId;
//   final String name;
//   final String email;
//   final String phone;
//   final String profileImg;
//   final String city;
//   final bool requested;
//
//   final String resumePath;
//   final String currentSalary;
//   final String expectedSalary;
//   final List<dynamic> workExperience;
//   final List<dynamic> education;
//   final List<dynamic> demoVideos;
//
//   RecommendedUserModel({
//     required this.userId,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.profileImg,
//     required this.city,
//     required this.requested,
//     required this.resumePath,
//     required this.currentSalary,
//     required this.expectedSalary,
//     required this.workExperience,
//     required this.education,
//     required this.demoVideos,
//   });
//
//   factory RecommendedUserModel.fromJson(Map<String, dynamic> json) {
//     return RecommendedUserModel(
//       userId: json["user_id"],
//       name: json["name"] ?? "",
//       email: json["email"] ?? "",
//       phone: json["phone"] ?? "",
//       profileImg: json["profile_img"] ?? "",
//       city: json["city"] ?? "",
//       requested: json["requested"] ?? false,
//       resumePath: json["resume_path"] ?? "",
//       currentSalary: json["current_salary"] ?? "",
//       expectedSalary: json["expected_salary"] ?? "",
//       workExperience: json["work_experience"] ?? [],
//       education: json["education"] ?? [],
//       demoVideos: json["demo_videos"] ?? [],
//     );
//   }
// }


class RecommendedUserModel {
  final int userId;
  final String name;
  final String email;
  final String phone;
  final String profileImg;
  final Resume? resume;
  final String country;
  final String state;
  final String city;
  final String? area;
  final String pincode;
  final String summary;
  final bool isFresher;
  final List<WorkExperience> workExperience;
  final List<Education> education;
  final List<TeachingExperience> teachingExperience;
  final String currentSalary;
  final String expectedSalary;
  final List<LanguageProficiency> languagesProficiency;
  final List<DemoVideo> demoVideos;
  final String jobSeekingStatus;
  final double aiScore;
  final bool requested;

  RecommendedUserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImg,
    this.resume,
    required this.country,
    required this.state,
    required this.city,
    this.area,
    required this.pincode,
    required this.summary,
    required this.isFresher,
    required this.workExperience,
    required this.education,
    required this.teachingExperience,
    required this.currentSalary,
    required this.expectedSalary,
    required this.languagesProficiency,
    required this.demoVideos,
    required this.jobSeekingStatus,
    required this.aiScore,
    required this.requested,
  });

  factory RecommendedUserModel.fromJson(Map<String, dynamic> json) {
    return RecommendedUserModel(
      userId: json["user_id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      profileImg: json["profile_img"] ?? "",
      resume: json["resume"] != null ? Resume.fromJson(json["resume"]) : null,
      country: json["country"] ?? "",
      state: json["state"] ?? "",
      city: json["city"] ?? "",
      area: json["area"],
      pincode: json["pincode"] ?? "",
      summary: json["summary"] ?? "",
      isFresher: json["is_fresher"] ?? false,
      workExperience: json["work_experience"] != null && json["work_experience"] is List
          ? List<WorkExperience>.from(
          json["work_experience"].map((x) => WorkExperience.fromJson(x)))
          : [],
      education: json["education"] != null
          ? List<Education>.from(
          json["education"].map((x) => Education.fromJson(x)))
          : [],
      teachingExperience: json["teaching_experience"] != null
          ? List<TeachingExperience>.from(
          json["teaching_experience"].map((x) => TeachingExperience.fromJson(x)))
          : [],
      currentSalary: json["current_salary"]?.toString() ?? "",
      expectedSalary: json["expected_salary"]?.toString() ?? "",
      languagesProficiency: json["languages_proficiency"] != null
          ? List<LanguageProficiency>.from(
          json["languages_proficiency"].map((x) => LanguageProficiency.fromJson(x)))
          : [],
      demoVideos: json["demo_videos"] != null
          ? List<DemoVideo>.from(
          json["demo_videos"].map((x) => DemoVideo.fromJson(x)))
          : [],
      jobSeekingStatus: json["job_seeking_status"] ?? "",
      aiScore: (json["ai_score"] as num?)?.toDouble() ?? 0.0,
      requested: json["requested"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "name": name,
    "email": email,
    "phone": phone,
    "profile_img": profileImg,
    "resume": resume?.toJson(),
    "country": country,
    "state": state,
    "city": city,
    "area": area,
    "pincode": pincode,
    "summary": summary,
    "is_fresher": isFresher,
    "work_experience": List<dynamic>.from(workExperience.map((x) => x.toJson())),
    "education": List<dynamic>.from(education.map((x) => x.toJson())),
    "teaching_experience": List<dynamic>.from(teachingExperience.map((x) => x.toJson())),
    "current_salary": currentSalary,
    "expected_salary": expectedSalary,
    "languages_proficiency": List<dynamic>.from(languagesProficiency.map((x) => x.toJson())),
    "demo_videos": List<dynamic>.from(demoVideos.map((x) => x.toJson())),
    "job_seeking_status": jobSeekingStatus,
    "ai_score": aiScore,
    "requested": requested,
  };
}

class WorkExperience {
  final int id;
  final int userId;
  final String? jobRole;
  final String? schoolName;
  final String? fromMonth;
  final int? fromYear;
  final String? toMonth;
  final int? toYear;
  final String? location;
  final String? compartmentLevel;
  final String? subject;
  final String? description;
  final int isPresent;
  final int isFresher;

  WorkExperience({
    required this.id,
    required this.userId,
    this.jobRole,
    this.schoolName,
    this.fromMonth,
    this.fromYear,
    this.toMonth,
    this.toYear,
    this.location,
    this.compartmentLevel,
    this.subject,
    this.description,
    required this.isPresent,
    required this.isFresher,
  });

  factory WorkExperience.fromJson(Map<String, dynamic> json) {
    return WorkExperience(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? 0,
      jobRole: json["job_role"],
      schoolName: json["school_name"],
      fromMonth: json["from_month"],
      fromYear: json["from_year"],
      toMonth: json["to_month"],
      toYear: json["to_year"],
      location: json["location"],
      compartmentLevel: json["compartment_level"],
      subject: json["subject"],
      description: json["description"],
      isPresent: json["is_present"] ?? 0,
      isFresher: json["is_fresher"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "job_role": jobRole,
    "school_name": schoolName,
    "from_month": fromMonth,
    "from_year": fromYear,
    "to_month": toMonth,
    "to_year": toYear,
    "location": location,
    "compartment_level": compartmentLevel,
    "subject": subject,
    "description": description,
    "is_present": isPresent,
    "is_fresher": isFresher,
  };
}

class Education {
  final int id;
  final int userId;
  final String? degree;
  final String? specialization;
  final String? collegeName;
  final int? fromYear;
  final String? fromMonth;
  final int? toYear;
  final String? toMonth;
  final int isPresent;
  final String? location;
  final String? description;

  Education({
    required this.id,
    required this.userId,
    this.degree,
    this.specialization,
    this.collegeName,
    this.fromYear,
    this.fromMonth,
    this.toYear,
    this.toMonth,
    required this.isPresent,
    this.location,
    this.description,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? 0,
      degree: json["degree"],
      specialization: json["specialization"],
      collegeName: json["college_name"],
      fromYear: json["from_year"],
      fromMonth: json["from_month"],
      toYear: json["to_year"],
      toMonth: json["to_month"],
      isPresent: json["is_present"] ?? 0,
      location: json["location"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "degree": degree,
    "specialization": specialization,
    "college_name": collegeName,
    "from_year": fromYear,
    "from_month": fromMonth,
    "to_year": toYear,
    "to_month": toMonth,
    "is_present": isPresent,
    "location": location,
    "description": description,
  };
}

class TeachingExperience {
  final int id;
  final int userId;
  final String? degree;
  final String? specialization;
  final String? collegeName;
  final int? fromYear;
  final String? fromMonth;
  final int? toYear;
  final String? toMonth;
  final int isPresent;
  final String? location;
  final String? description;

  TeachingExperience({
    required this.id,
    required this.userId,
    this.degree,
    this.specialization,
    this.collegeName,
    this.fromYear,
    this.fromMonth,
    this.toYear,
    this.toMonth,
    required this.isPresent,
    this.location,
    this.description,
  });

  factory TeachingExperience.fromJson(Map<String, dynamic> json) {
    return TeachingExperience(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? 0,
      degree: json["degree"],
      specialization: json["specialization"],
      collegeName: json["college_name"],
      fromYear: json["from_year"],
      fromMonth: json["from_month"],
      toYear: json["to_year"],
      toMonth: json["to_month"],
      isPresent: json["is_present"] ?? 0,
      location: json["location"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "degree": degree,
    "specialization": specialization,
    "college_name": collegeName,
    "from_year": fromYear,
    "from_month": fromMonth,
    "to_year": toYear,
    "to_month": toMonth,
    "is_present": isPresent,
    "location": location,
    "description": description,
  };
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

  Map<String, dynamic> toJson() => {
    "language": language,
    "proficiency": proficiency,
  };
}

class DemoVideo {
  final String url;
  final String name;
  final String size;

  DemoVideo({
    required this.url,
    required this.name,
    required this.size,
  });

  factory DemoVideo.fromJson(Map<String, dynamic> json) {
    return DemoVideo(
      url: json["url"] ?? "",
      name: json["name"] ?? "",
      size: json["size"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "url": url,
    "name": name,
    "size": size,
  };
}

class Resume {
  final String url;
  final String name;
  final String size;

  Resume({
    required this.url,
    required this.name,
    required this.size,
  });

  factory Resume.fromJson(Map<String, dynamic> json) {
    return Resume(
      url: json["url"] ?? "",
      name: json["name"] ?? "",
      size: json["size"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "url": url,
    "name": name,
    "size": size,
  };
}