// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_inspector2_enabler_enabler_args_doc}
/// The set of arguments for Enabler.
/// {@endtemplate}
/// {@macro pulumi_inspector2_enabler_enabler_args_doc}
class const EnablerArgs({
  /// Set of account IDs.
  /// Can contain one of: the Organization's Administrator Account, or one or more Member Accounts.
  required final pulumi.Input<List<String>> accountIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of resources to scan.
  /// Valid values are `EC2`, `ECR`, `LAMBDA`, `LAMBDA_CODE` and `CODE_REPOSITORY`.
  /// At least one item is required.
  required final pulumi.Input<List<String>> resourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIds': accountIds,
      'region': ?region,
      'resourceTypes': resourceTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIds: pulumi.decodeInput(
        map['accountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
