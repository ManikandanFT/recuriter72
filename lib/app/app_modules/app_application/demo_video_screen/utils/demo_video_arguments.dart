// import 'dart:convert';
// import '../../../../app_repositories/model/applicant_model.dart';
//
// /// Normalized arguments for DemoVideoScreen
// ///
// /// This class ensures consistent data structure regardless of navigation source:
// /// - UI Navigation (typed models)
// /// - Push Notifications (JSON maps)
// class DemoVideoArguments {
//   final int jobId;
//   final ApplicantModel? candidate;
//   final DemoClass? demoClass;
//   final String? activePlan;
//   final int? sourceTab;
//
//   DemoVideoArguments({
//     required this.jobId,
//     this.candidate,
//     this.demoClass,
//     this.activePlan,
//     this.sourceTab,
//   });
//
//   /// Creates DemoVideoArguments from GetX arguments
//   ///
//   /// Handles two sources:
//   /// 1. Normal UI Navigation:
//   ///    {
//   ///      'jobId': int,
//   ///      'candidate': ApplicantModel,
//   ///      'demoClass': DemoClass?,
//   ///      'activePlan': String?,
//   ///      'sourceTab': int?
//   ///    }
//   ///
//   /// 2. Push Notification:
//   ///    {
//   ///      'jobId': int,
//   ///      'candidate': Map<String, dynamic>,
//   ///      'demo_class': Map<String, dynamic> or String (JSON)
//   ///    }
//   factory DemoVideoArguments.fromGetArguments(Map<dynamic, dynamic>? args) {
//     if (args == null) {
//       throw ArgumentError('DemoVideoScreen requires arguments');
//     }
//
//     print("\n═══════════════════════════════════════════════════════");
//     print("🔵 DemoVideoArguments.fromGetArguments()");
//     print("═══════════════════════════════════════════════════════");
//     print("📦 Raw arguments: $args");
//     print("📦 Arguments type: ${args.runtimeType}");
//
//     // Parse jobId (supports both 'jobId' and 'job_post_id' keys)
//     final jobId = _parseJobId(args);
//     print("🆔 Parsed jobId: $jobId");
//
//     // Parse candidate
//     final candidate = _parseCandidate(args);
//     if (candidate != null) {
//       print("✅ Candidate parsed → Application ID: ${candidate.applicationId}");
//     } else {
//       print("⚠️ No candidate data available");
//     }
//
//     // Parse demoClass
//     final demoClass = _parseDemoClass(args, candidate);
//     if (demoClass != null) {
//       print("✅ DemoClass parsed → Title: ${demoClass.classTitle}");
//       print("   • Has Video: ${demoClass.demoVideo != null}");
//       print("   • Video URL: ${demoClass.demoVideo?.url ?? '(none)'}");
//     } else {
//       print("⚠️ No demoClass data available");
//     }
//
//     // Parse optional fields (only from UI navigation)
//     final activePlan = args['activePlan']?.toString();
//     final sourceTab = args['sourceTab'] is int ? args['sourceTab'] as int : null;
//
//     print("═══════════════════════════════════════════════════════\n");
//
//     return DemoVideoArguments(
//       jobId: jobId,
//       candidate: candidate,
//       demoClass: demoClass,
//       activePlan: activePlan,
//       sourceTab: sourceTab,
//     );
//   }
//
//   // =========================================================================
//   // PRIVATE PARSING METHODS
//   // =========================================================================
//
//   static int _parseJobId(Map<dynamic, dynamic> args) {
//     try {
//       final jobIdValue = args['jobId'] ?? args['job_post_id'];
//       if (jobIdValue is int) return jobIdValue;
//       if (jobIdValue is String) return int.tryParse(jobIdValue) ?? 0;
//       return 0;
//     } catch (e) {
//       print("⚠️ Error parsing jobId: $e");
//       return 0;
//     }
//   }
//
//   static ApplicantModel? _parseCandidate(Map<dynamic, dynamic> args) {
//     print("\n📦 PARSING CANDIDATE:");
//
//     final rawCandidate = args["candidate"];
//
//     if (rawCandidate == null) {
//       print("   ⚠️ No 'candidate' key in arguments");
//       return null;
//     }
//
//     print("   📥 Candidate data received (type: ${rawCandidate.runtimeType})");
//
//     try {
//       // Case 1: Already a model object (from UI navigation)
//       if (rawCandidate is ApplicantModel) {
//         print("   ✅ Candidate is already ApplicantModel (UI navigation)");
//         return rawCandidate;
//       }
//
//       // Case 2: JSON Map (from notification)
//       if (rawCandidate is Map) {
//         print("   🔄 Converting Map to ApplicantModel (notification)...");
//         final candidateMap = Map<String, dynamic>.from(rawCandidate);
//         print("   📋 Candidate Map keys: ${candidateMap.keys.toList()}");
//         return ApplicantModel.fromJson(candidateMap);
//       }
//
//       // Case 3: JSON String (from notification)
//       if (rawCandidate is String) {
//         print("   🔄 Parsing JSON string to ApplicantModel...");
//         final parsed = json.decode(rawCandidate);
//         if (parsed is Map) {
//           return ApplicantModel.fromJson(Map<String, dynamic>.from(parsed));
//         }
//       }
//
//       print("   ⚠️ Unknown candidate type: ${rawCandidate.runtimeType}");
//       return null;
//
//     } catch (e, stackTrace) {
//       print("   ❌ ERROR parsing candidate: $e");
//       print("   📍 Stack trace: $stackTrace");
//       return null;
//     }
//   }
//
//   static DemoClass? _parseDemoClass(
//     Map<dynamic, dynamic> args,
//     ApplicantModel? candidate,
//   ) {
//     print("\n🎬 PARSING DEMO CLASS:");
//
//     // Try explicit demoClass argument first (supports both 'demoClass' and 'demo_class')
//     final rawDemoClass = args["demoClass"] ?? args["demo_class"];
//
//     if (rawDemoClass != null) {
//       print("   📥 Explicit demoClass found (type: ${rawDemoClass.runtimeType})");
//
//       try {
//         // Case 1: Already a DemoClass object (from UI navigation)
//         if (rawDemoClass is DemoClass) {
//           print("   ✅ DemoClass is already a model object (UI navigation)");
//           return rawDemoClass;
//         }
//
//         // Case 2: JSON Map (from notification)
//         if (rawDemoClass is Map) {
//           print("   🔄 Converting Map to DemoClass (notification)...");
//           final demoMap = Map<String, dynamic>.from(rawDemoClass);
//           print("   📋 DemoClass Map keys: ${demoMap.keys.toList()}");
//           return _parseDemoClassMap(demoMap);
//         }
//
//         // Case 3: JSON String (from notification)
//         if (rawDemoClass is String) {
//           print("   🔄 Parsing JSON string to DemoClass...");
//           final parsed = json.decode(rawDemoClass);
//           if (parsed is Map) {
//             final demoMap = Map<String, dynamic>.from(parsed);
//             return _parseDemoClassMap(demoMap);
//           }
//         }
//
//         print("   ⚠️ Unknown demoClass type: ${rawDemoClass.runtimeType}");
//       } catch (e, stackTrace) {
//         print("   ❌ ERROR parsing explicit demoClass: $e");
//         print("   📍 Stack trace: $stackTrace");
//       }
//     } else {
//       print("   ℹ️ No explicit demoClass in arguments");
//     }
//
//     // Fallback: Try from candidate
//     if (candidate?.demoClass != null) {
//       print("   ✅ Using demoClass from candidate");
//       return candidate!.demoClass;
//     }
//
//     // Last resort: Create default with message
//     print("   ⚠️ No demo class data found - creating default");
//     return DemoClass(
//       classTitle: "No Title",
//       demoVideo: null,
//       message: "This candidate has not uploaded the demo class video yet",
//     );
//   }
//
//   static DemoClass _parseDemoClassMap(Map<String, dynamic> demoMap) {
//     print("      🔍 Parsing DemoClass map...");
//
//     DemoVideo? parsedVideo;
//     final rawDemoVideo = demoMap["demo_video"];
//
//     if (rawDemoVideo != null) {
//       print("      📹 demo_video found (type: ${rawDemoVideo.runtimeType})");
//
//       try {
//         // Handle if demo_video is already a DemoVideo object
//         if (rawDemoVideo is DemoVideo) {
//           parsedVideo = rawDemoVideo;
//           print("      ✅ demo_video is already DemoVideo object");
//         }
//         // Handle if demo_video is a Map
//         else if (rawDemoVideo is Map) {
//           final videoMap = Map<String, dynamic>.from(rawDemoVideo);
//           print("      📋 demo_video Map: $videoMap");
//           parsedVideo = DemoVideo.fromJson(videoMap);
//           print("      ✅ demo_video parsed from Map");
//         }
//         // Handle if demo_video is a JSON String
//         else if (rawDemoVideo is String) {
//           print("      🔄 demo_video is JSON string, parsing...");
//           final parsed = json.decode(rawDemoVideo);
//           if (parsed is Map) {
//             parsedVideo = DemoVideo.fromJson(Map<String, dynamic>.from(parsed));
//             print("      ✅ demo_video parsed from JSON string");
//           }
//         }
//       } catch (e) {
//         print("      ⚠️ Error parsing demo_video: $e");
//       }
//     } else {
//       print("      ℹ️ No demo_video in demoClass map");
//     }
//
//     return DemoClass(
//       classTitle: demoMap["class_title"]?.toString() ?? "No Title",
//       demoVideo: parsedVideo,
//       message: demoMap["message"]?.toString() ??
//           (parsedVideo == null
//               ? "This candidate has not uploaded the demo class video yet"
//               : null),
//     );
//   }
//
//   /// Converts back to Map format for passing to Get.arguments
//   Map<String, dynamic> toMap() {
//     return {
//       'jobId': jobId,
//       if (candidate != null) 'candidate': candidate,
//       if (demoClass != null) 'demoClass': demoClass,
//       if (activePlan != null) 'activePlan': activePlan,
//       if (sourceTab != null) 'sourceTab': sourceTab,
//     };
//   }
//
//   @override
//   String toString() {
//     return 'DemoVideoArguments(jobId: $jobId, hasCandidate: ${candidate != null}, hasDemoClass: ${demoClass != null})';
//   }
// }


import 'dart:convert';
import '../../../../app_repositories/model/applicant_model.dart';

/// Normalized arguments for DemoVideoScreen
///
/// This class ensures consistent data structure regardless of navigation source:
/// - UI Navigation (typed models)
/// - Push Notifications (JSON maps)
class DemoVideoArguments {
  final int jobId;
  final ApplicantModel? candidate;
  final DemoClass? demoClass;
  final String? activePlan;
  final int? sourceTab;
  final int? planId;

  DemoVideoArguments({
    required this.jobId,
    this.candidate,
    this.demoClass,
    this.activePlan,
    this.sourceTab,
    this.planId,
  });

  factory DemoVideoArguments.fromGetArguments(Map<dynamic, dynamic>? args) {
    if (args == null) {
      throw ArgumentError('DemoVideoScreen requires arguments');
    }

    print("\n═══════════════════════════════════════════════════════");
    print("🔵 DemoVideoArguments.fromGetArguments()");
    print("═══════════════════════════════════════════════════════");
    print("📦 Raw arguments: $args");

    // JobId
    final jobId = _parseJobId(args);
    print("🆔 Parsed jobId: $jobId");

    // Candidate
    final candidate = _parseCandidate(args);
    print("👤 Candidate exists: ${candidate != null}");

    // Demo class
    final demoClass = _parseDemoClass(args, candidate);
    print("🎬 DemoClass exists: ${demoClass != null}");
    print("   • Title: ${demoClass?.classTitle}");
    print("   • Has Video: ${demoClass?.demoVideo != null}");
    print("   • Video URL: ${demoClass?.demoVideo?.url}");

    return DemoVideoArguments(
      jobId: jobId,
      candidate: candidate,
      demoClass: demoClass,
      activePlan: args['activePlan']?.toString(),
      sourceTab: args['sourceTab'] is int ? args['sourceTab'] : null,
      planId: args['planId'] as int?,
    );
  }

  // ===============================================================
  // PRIVATE METHODS
  // ===============================================================

  static int _parseJobId(Map<dynamic, dynamic> args) {
    final value = args['jobId'] ?? args['job_post_id'];
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static ApplicantModel? _parseCandidate(Map<dynamic, dynamic> args) {
    final rawCandidate = args["candidate"];

    if (rawCandidate == null) return null;

    try {
      if (rawCandidate is ApplicantModel) {
        return rawCandidate;
      }

      if (rawCandidate is Map) {
        return ApplicantModel.fromJson(
          Map<String, dynamic>.from(rawCandidate),
        );
      }

      if (rawCandidate is String) {
        final decoded = json.decode(rawCandidate);
        if (decoded is Map) {
          return ApplicantModel.fromJson(
            Map<String, dynamic>.from(decoded),
          );
        }
      }
    } catch (e) {
      print("❌ Candidate parse error: $e");
    }

    return null;
  }

  static DemoClass? _parseDemoClass(
      Map<dynamic, dynamic> args,
      ApplicantModel? candidate,
      ) {
    print("\n🎬 PARSING DEMO CLASS");

    /// 🔥 IMPORTANT: candidate.demoClass has FIRST PRIORITY
    if (candidate?.demoClass != null) {
      print("✅ Using demoClass from candidate");
      return candidate!.demoClass;
    }

    /// Explicit argument (notification / edge cases)
    final rawDemoClass = args["demoClass"] ?? args["demo_class"];

    if (rawDemoClass != null) {
      print("📥 Explicit demoClass found: ${rawDemoClass.runtimeType}");

      try {
        if (rawDemoClass is DemoClass) {
          return rawDemoClass;
        }

        if (rawDemoClass is Map) {
          return _parseDemoClassMap(
            Map<String, dynamic>.from(rawDemoClass),
          );
        }

        if (rawDemoClass is String) {
          final decoded = json.decode(rawDemoClass);
          if (decoded is Map) {
            return _parseDemoClassMap(
              Map<String, dynamic>.from(decoded),
            );
          }
        }
      } catch (e) {
        print("❌ demoClass parse error: $e");
      }
    }

    print("⚠️ No demoClass found anywhere");
    return null; // ❗ DO NOT CREATE FAKE DATA
  }

  static DemoClass _parseDemoClassMap(Map<String, dynamic> demoMap) {
    DemoVideo? video;

    final rawVideo = demoMap["demo_video"];
    if (rawVideo != null) {
      try {
        if (rawVideo is DemoVideo) {
          video = rawVideo;
        } else if (rawVideo is Map) {
          video = DemoVideo.fromJson(
            Map<String, dynamic>.from(rawVideo),
          );
        } else if (rawVideo is String) {
          final decoded = json.decode(rawVideo);
          if (decoded is Map) {
            video = DemoVideo.fromJson(
              Map<String, dynamic>.from(decoded),
            );
          }
        }
      } catch (e) {
        print("⚠️ demo_video parse error: $e");
      }
    }

    return DemoClass(
      classTitle: demoMap["class_title"]?.toString(),
      demoVideo: video,
      message: demoMap["message"]?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'jobId': jobId,
      if (candidate != null) 'candidate': candidate,
      if (demoClass != null) 'demoClass': demoClass,
      if (activePlan != null) 'activePlan': activePlan,
      if (sourceTab != null) 'sourceTab': sourceTab,
    };
  }

  @override
  String toString() {
    return 'DemoVideoArguments(jobId: $jobId, '
        'candidate: ${candidate != null}, '
        'demoClass: ${demoClass != null})';
  }
}
