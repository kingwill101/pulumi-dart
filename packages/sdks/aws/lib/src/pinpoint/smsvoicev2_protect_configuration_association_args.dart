// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_smsvoicev2_protect_configuration_association_smsvoicev2_protect_configuration_association_args_doc}
/// The set of arguments for Smsvoicev2ProtectConfigurationAssociation.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_protect_configuration_association_smsvoicev2_protect_configuration_association_args_doc}
class Smsvoicev2ProtectConfigurationAssociationArgs {
  /// Name of the configuration set.
  final pulumi.Input<String> configurationSetName;
  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String> protectConfigurationId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** A configuration set can have only one protect configuration. Creating this resource for a configuration set that already has a protect configuration replaces it.
  final pulumi.Input<String?>? region;

  /// Creates a new [Smsvoicev2ProtectConfigurationAssociationArgs].
  /// [configurationSetName] Name of the configuration set.
  /// [protectConfigurationId] ID of the protect configuration.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  const Smsvoicev2ProtectConfigurationAssociationArgs({
    required this.configurationSetName,
    required this.protectConfigurationId,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': configurationSetName,
      'protectConfigurationId': protectConfigurationId,
      'region': ?region,
    };
  }

  factory Smsvoicev2ProtectConfigurationAssociationArgs.fromMap(Map<String, dynamic> map) {
    return Smsvoicev2ProtectConfigurationAssociationArgs(
      configurationSetName: pulumi.Input.fromValue(map['configurationSetName'] as String),
      protectConfigurationId: pulumi.Input.fromValue(map['protectConfigurationId'] as String),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
