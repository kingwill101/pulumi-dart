// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define behaviors on logging.
class const GoogleCloudDialogflowCxV3beta1AdvancedSettingsLoggingSettingsResponse({
  /// If true, DF Interaction logging is currently enabled.
  required final pulumi.Input<bool> enableInteractionLogging,

  /// If true, StackDriver logging is currently enabled.
  required final pulumi.Input<bool> enableStackdriverLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInteractionLogging': enableInteractionLogging,
      'enableStackdriverLogging': enableStackdriverLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInteractionLogging: pulumi.decodeInput(
        map['enableInteractionLogging'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
