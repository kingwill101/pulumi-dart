// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_macie2_organization_configuration_organization_configuration_args_doc}
/// The set of arguments for OrganizationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_macie2_organization_configuration_organization_configuration_args_doc}
class const OrganizationConfigurationArgs({
  /// Whether to enable Amazon Macie automatically for accounts that are added to the organization in AWS Organizations.
  required final pulumi.Input<bool> autoEnable,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoEnable': autoEnable, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeInput(map['autoEnable'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
