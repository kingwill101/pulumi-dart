// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Smsvoicev2ProtectConfigurationAssociation resources.
class const Smsvoicev2ProtectConfigurationAssociationState({
  /// Name of the configuration set.
  final pulumi.Input<String?>? configurationSetName,

  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? protectConfigurationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** A configuration set can have only one protect configuration. Creating this resource for a configuration set that already has a protect configuration replaces it.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': ?configurationSetName,
      'protectConfigurationId': ?protectConfigurationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      protectConfigurationId: pulumi.decodeOptionalInput(
        map['protectConfigurationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
