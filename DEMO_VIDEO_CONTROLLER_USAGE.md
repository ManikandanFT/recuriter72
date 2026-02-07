# DemoVideoController - Complete Usage Guide

## Overview
The `DemoVideoController` now robustly handles both:
1. **Normal navigation** - where `candidate` and `demoClass` are already Dart model objects
2. **Push notifications** - where data comes as nested JSON maps or strings

## Features

✅ **Multi-format parsing**: Handles JSON strings, Maps, and model objects
✅ **Nested data support**: Correctly parses `demo_class.demo_video` at any depth
✅ **Default values**: Falls back to "No Title" and default message when data is missing
✅ **Source detection**: Automatically detects notification vs normal navigation
✅ **Debug logging**: Comprehensive print statements for troubleshooting
✅ **Error handling**: Graceful degradation with try-catch blocks

---

## Example 1: Normal Navigation (Dart Objects)

```dart
// From another screen, navigate with Dart model objects
Get.toNamed(
  AppRoutes.demoVideo,
  arguments: {
    'jobId': 123,
    'candidate': ApplicantModel(
      applicationId: 320,
      currentStatus: "Demo Request",
      profile: profileData,
      demoClass: DemoClass(
        classTitle: "Advanced Mathematics",
        demoVideo: DemoVideo(
          url: "https://example.com/video.mp4",
          name: "demo_video.mp4",
          size: "2.5 MB",
        ),
        message: null,
      ),
    ),
    'demoClass': null, // Optional - can override candidate.demoClass
  },
);
```

**Expected Output:**
```
════════════════════════════════════════════════════════════
🔵 DemoVideoController → onInit() called
════════════════════════════════════════════════════════════
🔵 Raw arguments received: {jobId: 123, candidate: Instance of 'ApplicantModel', ...}
🔵 Arguments type: _Map<String, dynamic>
🆔 Job ID: 123
📱 Source: NORMAL NAVIGATION

📦 PARSING CANDIDATE:
   📥 Candidate data received (type: ApplicantModel)
   ✅ Candidate is already ApplicantModel (normal navigation)
✅ Candidate parsed → Application ID: 320

🎬 PARSING DEMO CLASS:
   ℹ️ No explicit demoClass in arguments
   ✅ Using demoClass from candidate

🔗 EXTRACTING VIDEO URL:
   ✅ Video URL found: https://example.com/video.mp4
   📹 Video name: demo_video.mp4
   📦 Video size: 2.5 MB

📊 FINAL PARSED DATA:
   • Class Title: Advanced Mathematics
   • Has Video: true
   • Video URL: https://example.com/video.mp4
   • Message: (none)

🚀 Initializing video player with URL: https://example.com/video.mp4
════════════════════════════════════════════════════════════
✅ DemoVideoController initialization complete
```

---

## Example 2: Push Notification (Nested JSON)

```dart
// FCM notification payload
{
  "job_post_id": 190,
  "user_id": 413,
  "demo_class": {
    "class_title": "Physics Fundamentals",
    "demo_video": {
      "url": "http://192.168.29.163:8000/videos/demo.mp4",
      "name": "physics_demo.mp4",
      "size": "139.35 KB"
    }
  },
  "recruiter_id": 127,
  "application_id": 320
}

// In your notification handler:
Get.toNamed(
  AppRoutes.demoVideo,
  arguments: notificationData, // Pass the entire notification payload
);
```

**Expected Output:**
```
════════════════════════════════════════════════════════════
🔵 DemoVideoController → onInit() called
════════════════════════════════════════════════════════════
🔵 Raw arguments received: {job_post_id: 190, user_id: 413, demo_class: {...}, ...}
🔵 Arguments type: _Map<String, dynamic>
🆔 Job ID: 190
📱 Source: PUSH NOTIFICATION

📦 PARSING CANDIDATE:
   ⚠️ No 'candidate' key in arguments
   🔄 Attempting to construct from notification data...
✅ Candidate parsed → Application ID: 320

🎬 PARSING DEMO CLASS:
   📥 Explicit demoClass found (type: _Map<String, dynamic>)
   🔄 Converting Map to DemoClass...
   📋 DemoClass Map keys: [class_title, demo_video]
   📋 DemoClass Map content: {class_title: Physics Fundamentals, demo_video: {...}}
      🔍 Parsing DemoClass map...
      📹 demo_video found (type: _Map<String, dynamic>)
      📋 demo_video Map: {url: http://192.168.29.163:8000/videos/demo.mp4, name: physics_demo.mp4, size: 139.35 KB}
      ✅ demo_video parsed from Map
   ✅ DemoClass parsed successfully

🔗 EXTRACTING VIDEO URL:
   ✅ Video URL found: http://192.168.29.163:8000/videos/demo.mp4
   📹 Video name: physics_demo.mp4
   📦 Video size: 139.35 KB

📊 FINAL PARSED DATA:
   • Class Title: Physics Fundamentals
   • Has Video: true
   • Video URL: http://192.168.29.163:8000/videos/demo.mp4
   • Message: (none)

🚀 Initializing video player with URL: https://192.168.29.163:8000/videos/demo.mp4
════════════════════════════════════════════════════════════
✅ DemoVideoController initialization complete
```

---

## Example 3: Missing Video Data (Default Fallback)

```dart
// Notification without demo_video
{
  "job_post_id": 190,
  "application_id": 320,
  "demo_class": {
    "class_title": "Chemistry Basics"
    // No demo_video field
  }
}
```

**Expected Output:**
```
════════════════════════════════════════════════════════════
🔵 DemoVideoController → onInit() called
════════════════════════════════════════════════════════════
🆔 Job ID: 190
📱 Source: PUSH NOTIFICATION

📦 PARSING CANDIDATE:
   ⚠️ No 'candidate' key in arguments
   🔄 Attempting to construct from notification data...
✅ Candidate parsed → Application ID: 320

🎬 PARSING DEMO CLASS:
   📥 Explicit demoClass found (type: _Map<String, dynamic>)
   🔄 Converting Map to DemoClass...
   📋 DemoClass Map keys: [class_title]
   📋 DemoClass Map content: {class_title: Chemistry Basics}
      🔍 Parsing DemoClass map...
      ℹ️ No demo_video in demoClass map
   ✅ DemoClass parsed successfully

🔗 EXTRACTING VIDEO URL:
   ⚠️ demoClass.demoVideo is null

📊 FINAL PARSED DATA:
   • Class Title: Chemistry Basics
   • Has Video: false
   • Video URL: (none)
   • Message: This candidate has not uploaded the demo class video yet

⚪ No demo video URL available - using default message
════════════════════════════════════════════════════════════
✅ DemoVideoController initialization complete
```

---

## Example 4: JSON String in Notification (FCM sometimes sends stringified JSON)

```dart
// Some FCM configurations send nested objects as JSON strings
{
  "job_post_id": 190,
  "application_id": 320,
  "demo_class": "{\"class_title\":\"Biology\",\"demo_video\":{\"url\":\"https://example.com/bio.mp4\",\"name\":\"bio.mp4\",\"size\":\"1.2 MB\"}}"
}
```

**The controller will:**
1. Detect it's a String
2. Use `json.decode()` to parse it
3. Extract nested `demo_video` from the parsed Map
4. Create proper DemoClass and DemoVideo objects

---

## Key Implementation Details

### 1. Source Detection
```dart
bool _isNotificationSource(Map<dynamic, dynamic> arguments) {
  return arguments.containsKey('application_id') ||
         arguments.containsKey('recruiter_id') ||
         arguments.containsKey('user_id');
}
```

### 2. Multi-format Candidate Parsing
```dart
// Handles:
- ApplicantModel (already parsed)
- Map<String, dynamic> (from navigation or notification)
- String (JSON string from FCM)
- Constructs minimal ApplicantModel from notification data if needed
```

### 3. Nested DemoClass Parsing
```dart
// Handles:
- DemoClass object (normal navigation)
- Map with nested demo_video (notification)
- JSON string (stringified notification)
- Recursively parses demo_video inside demo_class
```

### 4. Default Values
```dart
DemoClass(
  classTitle: "No Title",          // Default when missing
  demoVideo: null,                  // Null when not uploaded
  message: "This candidate has not uploaded the demo class video yet",
);
```

---

## Troubleshooting

### Problem: "demoClass.demoVideo is null" but data exists in notification

**Solution:** Check the debug logs:
```
📋 DemoClass Map content: {...}
📹 demo_video found (type: ...)
```

If you see this, the data is being received but may have a different key name. Update the parsing logic to check for both:
```dart
final rawDemoVideo = demoMap["demo_video"] ?? demoMap["demoVideo"];
```

### Problem: Video URL is empty

**Check:**
1. Is `demo_video.url` present in the notification payload?
2. Look for the log: `🔗 EXTRACTING VIDEO URL:`
3. Check if the URL is being extracted correctly

### Problem: Intermittent failures

**Common causes:**
- FCM sometimes sends data as strings vs maps
- Different notification types use different key formats
- Solution: The new controller handles all these cases automatically

---

## Testing Checklist

- [ ] Normal navigation with full ApplicantModel
- [ ] Push notification with nested JSON map
- [ ] Push notification with JSON strings
- [ ] Missing demo_video (should show default message)
- [ ] Missing demo_class (should create default)
- [ ] Both `demo_class` and `demoClass` key variations
- [ ] Both `job_post_id` and `jobId` key variations

---

## Summary

The refactored `DemoVideoController.onInit()` now:

1. ✅ **Detects the source** (notification vs navigation)
2. ✅ **Parses candidate** from any format (object, map, or string)
3. ✅ **Recursively parses demoClass** and nested `demo_video`
4. ✅ **Handles JSON strings** from FCM notifications
5. ✅ **Provides defaults** when data is missing
6. ✅ **Logs every step** for easy debugging
7. ✅ **Extracts videoUrl** safely with null checks

No more intermittent null errors! 🎉
