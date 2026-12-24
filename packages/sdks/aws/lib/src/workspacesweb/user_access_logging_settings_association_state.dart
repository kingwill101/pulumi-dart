// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserAccessLoggingSettingsAssociation resources.
class const UserAccessLoggingSettingsAssociationState({
  /// ARN of the portal to associate with the user access logging settings. Forces replacement if changed.
  final pulumi.Input<String?>? portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the user access logging settings to associate with the portal. Forces replacement if changed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userAccessLoggingSettingsArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portalArn': ?portalArn,
      'region': ?region,
      'userAccessLoggingSettingsArn': ?userAccessLoggingSettingsArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portalArn: pulumi.decodeOptionalInput(
        map['portalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userAccessLoggingSettingsArn: pulumi.decodeOptionalInput(
        map['userAccessLoggingSettingsArn'],
        pulumi.decodeString,
      ),
    );
  }
}
