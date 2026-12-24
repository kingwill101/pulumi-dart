// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_smsvoicev2_protect_configuration_association_smsvoicev2_protect_configuration_association_args_doc}
/// The set of arguments for Smsvoicev2ProtectConfigurationAssociation.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_protect_configuration_association_smsvoicev2_protect_configuration_association_args_doc}
class const Smsvoicev2ProtectConfigurationAssociationArgs({
  /// Name of the configuration set.
  required final pulumi.Input<String> configurationSetName,

  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> protectConfigurationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** A configuration set can have only one protect configuration. Creating this resource for a configuration set that already has a protect configuration replaces it.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': configurationSetName,
      'protectConfigurationId': protectConfigurationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSetName: pulumi.decodeInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      protectConfigurationId: pulumi.decodeInput(
        map['protectConfigurationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
