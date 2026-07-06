import 'package:live_activities/live_activities.dart';

class LiveActivityService {
  final LiveActivities _plugin = LiveActivities();

  static const String appGroupId = 'group.com.trial.liveactivity';

  void init() {
    _plugin.init(appGroupId: appGroupId);
  }

  Future<bool> isSupported() {
    return _plugin.areActivitiesEnabled();
  }

  Future<String?> startActivity() async {
    await _plugin.endAllActivities();

    final data = <String, dynamic>{};

    return _plugin.createActivity('ride_activity', data);
  }

  Future<void> endAll() {
    return _plugin.endAllActivities();
  }

  void dispose() {
    _plugin.dispose();
  }
}