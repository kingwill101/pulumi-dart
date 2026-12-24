// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IpAccessSettingsAssociation resources.
class const IpAccessSettingsAssociationState({
  /// ARN of the IP access settings to associate with the portal. Forces replacement if changed.
  final pulumi.Input<String?>? ipAccessSettingsArn,

  /// ARN of the portal to associate with the IP access settings. Forces replacement if changed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAccessSettingsArn': ?ipAccessSettingsArn,
      'portalArn': ?portalArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAccessSettingsArn: pulumi.decodeOptionalInput(
        map['ipAccessSettingsArn'],
        pulumi.decodeString,
      ),
      portalArn: pulumi.decodeOptionalInput(
        map['portalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
