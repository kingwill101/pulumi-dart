// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_smsvoicev2_account_default_protect_configuration_smsvoicev2_account_default_protect_configuration_args_doc}
/// The set of arguments for Smsvoicev2AccountDefaultProtectConfiguration.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_account_default_protect_configuration_smsvoicev2_account_default_protect_configuration_args_doc}
class const Smsvoicev2AccountDefaultProtectConfigurationArgs({
  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> protectConfigurationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** The `accountDefault` attribute of `aws.pinpoint.Smsvoicev2ProtectConfiguration` changes when this resource is applied, and Terraform shows the new value after the next refresh.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protectConfigurationId': protectConfigurationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protectConfigurationId: pulumi.decodeInput(
        map['protectConfigurationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
