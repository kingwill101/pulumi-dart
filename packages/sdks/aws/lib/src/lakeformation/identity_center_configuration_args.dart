// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lakeformation_identity_center_configuration_identity_center_configuration_args_doc}
/// The set of arguments for IdentityCenterConfiguration.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_identity_center_configuration_identity_center_configuration_args_doc}
class const IdentityCenterConfigurationArgs({
  /// Identifier for the Data Catalog.
  /// By default, the account ID.
  final pulumi.Input<String?>? catalogId,

  /// ARN of the IAM Identity Center Instance to associate.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> instanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'instanceArn': instanceArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
