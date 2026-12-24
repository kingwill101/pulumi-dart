// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GlobalSettings resources.
class const GlobalSettingsState({
  /// Resources and their opt-in preferences for the account. For a list of inputs, see [UpdateGlobalSettings](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_UpdateGlobalSettings.html) in the AWS Backup Developer Guide.
  final pulumi.Input<Map<String, String>?>? globalSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'globalSettings': ?globalSettings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalSettings: pulumi.decodeOptionalInput(
        map['globalSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
