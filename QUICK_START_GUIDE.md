# Quick Start Guide - DemoVideoScreen Fix

## What Was Fixed?

✅ **Normal navigation** works from UI
✅ **Notification navigation** works from push notifications
✅ **After notification** → normal navigation still works
✅ **No state pollution** between navigation sources
✅ **No empty data** or null values

---

## Files Changed

1. **NEW:** `lib/app/app_modules/app_application/demo_video_screen/utils/demo_video_arguments.dart`
   - Normalizes arguments from both sources

2. **UPDATED:** `lib/app/app_modules/app_application/demo_video_screen/binding/demo_video_binding.dart`
   - Changed from `Get.put()` to `Get.lazyPut()` with `fenix: true`

3. **UPDATED:** `lib/app/app_modules/app_application/demo_video_screen/controller/demo_video_controller.dart`
   - Simplified `onInit()` to use `DemoVideoArguments`

4. **UPDATED:** `lib/app/app_repositories/firebase/firebase_service.dart`
   - Updated `handleNotificationTap()` to send complete data structure

---

## How to Navigate to DemoVideoScreen

### From UI (Typed Models)

```dart
Get.toNamed(
  AppRoutes.demoVideoScreen,
  arguments: {
    'jobId': jobId,
    'candidate': applicantModel,      // ApplicantModel instance
    'demoClass': demoClass,           // DemoClass instance (optional)
    'activePlan': 'premium',          // String (optional)
    'sourceTab': 2,                   // int (optional)
  },
);
```

### From Notification (JSON Map)

```dart
Get.toNamed(
  AppRoutes.demoVideoScreen,
  arguments: {
    'jobId': applicationId,
    'candidate': {
      'application_id': applicationId,
      'current_status': 'Demo Request',
      'profile': null,
      'demo_class': {
        'class_title': 'Human Body',
        'message': '',
        'demo_video': {
          'url': 'https://...',
          'name': 'demo.mp4',
          'size': '10 MB',
        },
      },
      'interview_details': null,
    },
  },
);
```

**Both formats work!** The `DemoVideoArguments` class handles the conversion automatically.

---

## Testing

### Test Normal Navigation
```dart
// From any screen:
Get.toNamed(
  AppRoutes.demoVideoScreen,
  arguments: {
    'jobId': 123,
    'candidate': myApplicantModel,
  },
);
```

### Test Notification Navigation
1. Send a push notification with this payload:
```json
{
  "application_id": "123",
  "current_status": "Demo Request",
  "demo_class": {
    "class_title": "Test Class",
    "demo_video": {
      "url": "https://example.com/video.mp4",
      "name": "demo.mp4",
      "size": "5 MB"
    }
  }
}
```
2. Tap the notification
3. Screen should open with video loaded

### Test Sequential Navigation
1. Open from notification → Verify data loads
2. Navigate back
3. Open from UI → Verify data loads (should NOT show notification data)
4. Repeat steps 1-3 multiple times → Each time should work correctly

---

## Debug Logging

All parsing steps are logged. Check the console for:

```
═══════════════════════════════════════════════════════
🔵 DemoVideoArguments.fromGetArguments()
═══════════════════════════════════════════════════════
📦 Raw arguments: {jobId: 123, candidate: Instance of 'ApplicantModel'}
🆔 Parsed jobId: 123

📦 PARSING CANDIDATE:
   ✅ Candidate is already ApplicantModel (UI navigation)

🎬 PARSING DEMO CLASS:
   ✅ DemoClass is already a model object (UI navigation)

═══════════════════════════════════════════════════════

📊 CONTROLLER INITIALIZED:
   • Job ID: 123
   • Has Candidate: true
   • Application ID: 456
   • Class Title: Human Body
   • Has Video: true
   • Video URL: https://example.com/video.mp4
```

If you see errors, check:
1. Are arguments being passed?
2. Is the data structure correct?
3. Check the stack trace in logs

---

## Key Architecture Points

### 1. Fresh Controller Every Time
```dart
Get.lazyPut(
  () => DemoVideoController(),
  fenix: true,  // ← This ensures fresh instance
);
```

### 2. Argument Normalization
```dart
// In controller:
final args = DemoVideoArguments.fromGetArguments(Get.arguments);
// Now use: args.jobId, args.candidate, args.demoClass
```

### 3. No Manual Parsing in Controller
The controller is now super simple:
```dart
@override
void onInit() {
  super.onInit();

  final args = DemoVideoArguments.fromGetArguments(Get.arguments);

  jobId = args.jobId;
  candidate = args.candidate;
  demoClass = args.demoClass;
  videoUrl = demoClass?.demoVideo?.url ?? "";

  if (videoUrl.isNotEmpty) {
    initializeVideo();
  }
}
```

---

## Common Issues & Solutions

### Issue: "Controller not found"
**Solution:** Binding is using `lazyPut` now, controller is created on first access. This is expected behavior.

### Issue: "Null pointer exception on candidate"
**Solution:** Check arguments being passed. Use debug logs to see what's received.

### Issue: "Old data showing after notification"
**Solution:** This should be fixed now. If still happening, check if `fenix: true` is set in binding.

### Issue: "Video not loading"
**Solution:**
1. Check if `demoClass.demoVideo.url` exists
2. Check console logs for video initialization
3. Verify URL is valid HTTPS (HTTP urls are upgraded to HTTPS automatically)

---

## Need Help?

1. Check `DEMO_VIDEO_SOLUTION.md` for detailed explanation
2. Look for console logs with 🔵, 📦, ✅, ⚠️, ❌ prefixes
3. Verify your arguments match one of the two formats shown above

---

## Summary

The fix is now live. Both UI navigation and push notification navigation work independently and correctly. No state pollution, no empty data, no null values. Just pass your arguments in either format and it works! ✅
