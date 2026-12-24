// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseKeyWebSettingsChallengeSettingsActionSetting({
  /// The action name.
  required final pulumi.Input<String> action,

  /// A challenge is triggered if the end-user score is below that threshold. Value must be between 0 and 1 (inclusive).
  required final pulumi.Input<double> scoreThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'scoreThreshold': scoreThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      scoreThreshold: pulumi.decodeInput(
        map['scoreThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
