// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'start_activity_intent_response.dart';

/// Message for specifying the start activities to crawl.
class const RoboStartingIntentResponse({
  /// An intent that starts the main launcher activity.
  required final pulumi.Input<Map<String, dynamic>> launcherActivity,

  /// Skips the starting activity
  required final pulumi.Input<Map<String, dynamic>> noActivity,

  /// An intent that starts an activity with specific details.
  required final pulumi.Input<StartActivityIntentResponse> startActivity,

  /// Timeout in seconds for each intent.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launcherActivity': launcherActivity,
      'noActivity': noActivity,
      'startActivity':
          pulumi.Input.mapInputValue<
            StartActivityIntentResponse,
            Map<String, dynamic>
          >(startActivity, (value) => value.toMap()),
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launcherActivity: pulumi.decodeInput(
        map['launcherActivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      noActivity: pulumi.decodeInput(
        map['noActivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      startActivity: pulumi.decodeObjectInput(
        map['startActivity'],
        StartActivityIntentResponse.fromMap,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
