// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'start_activity_intent.dart';

/// Message for specifying the start activities to crawl.
class const RoboStartingIntent({
  /// An intent that starts the main launcher activity.
  final pulumi.Input<Map<String, dynamic>?>? launcherActivity,

  /// Skips the starting activity
  final pulumi.Input<Map<String, dynamic>?>? noActivity,

  /// An intent that starts an activity with specific details.
  final pulumi.Input<StartActivityIntent?>? startActivity,

  /// Timeout in seconds for each intent.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launcherActivity': ?launcherActivity,
      'noActivity': ?noActivity,
      'startActivity':
          ?pulumi.Input.mapOptionalInputValue<
            StartActivityIntent,
            Map<String, dynamic>
          >(startActivity, (value) => value.toMap()),
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launcherActivity: pulumi.decodeOptionalInput(
        map['launcherActivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      noActivity: pulumi.decodeOptionalInput(
        map['noActivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      startActivity: pulumi.decodeOptionalObjectInput(
        map['startActivity'],
        StartActivityIntent.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
