// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_get_policies_get_policies_args_doc}
/// Arguments for getPolicies.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_get_policies_get_policies_args_doc}
class const GetPoliciesArgs({
  /// Filter expression for listing policies, as documented in the Cloud Identity Policy API policies.list method.
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': ?filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
