// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define behaviors on logging.
class const GoogleCloudDialogflowCxV3beta1AdvancedSettingsLoggingSettings({
  /// If true, DF Interaction logging is currently enabled.
  final pulumi.Input<bool?>? enableInteractionLogging,

  /// If true, StackDriver logging is currently enabled.
  final pulumi.Input<bool?>? enableStackdriverLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInteractionLogging': ?enableInteractionLogging,
      'enableStackdriverLogging': ?enableStackdriverLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInteractionLogging: pulumi.decodeOptionalInput(
        map['enableInteractionLogging'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
