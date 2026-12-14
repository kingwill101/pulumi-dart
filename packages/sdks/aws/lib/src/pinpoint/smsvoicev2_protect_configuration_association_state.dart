// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Smsvoicev2ProtectConfigurationAssociation resources.
class Smsvoicev2ProtectConfigurationAssociationState {
  /// Name of the configuration set.
  final pulumi.Input<String?>? configurationSetName;
  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? protectConfigurationId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** A configuration set can have only one protect configuration. Creating this resource for a configuration set that already has a protect configuration replaces it.
  final pulumi.Input<String?>? region;

  /// Creates a new [Smsvoicev2ProtectConfigurationAssociationState].
  /// [configurationSetName] Name of the configuration set.
  /// [protectConfigurationId] ID of the protect configuration.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  const Smsvoicev2ProtectConfigurationAssociationState({
    this.configurationSetName,
    this.protectConfigurationId,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': ?configurationSetName,
      'protectConfigurationId': ?protectConfigurationId,
      'region': ?region,
    };
  }

  factory Smsvoicev2ProtectConfigurationAssociationState.fromMap(Map<String, dynamic> map) {
    return Smsvoicev2ProtectConfigurationAssociationState(
      configurationSetName: (() { final guardedValue = map['configurationSetName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      protectConfigurationId: (() { final guardedValue = map['protectConfigurationId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
