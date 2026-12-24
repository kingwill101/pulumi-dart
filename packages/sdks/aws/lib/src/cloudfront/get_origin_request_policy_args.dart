// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_origin_request_policy_get_origin_request_policy_args_doc}
/// Arguments for getOriginRequestPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_origin_request_policy_get_origin_request_policy_args_doc}
class const GetOriginRequestPolicyArgs({
  /// Identifier for the origin request policy.
  final pulumi.Input<String?>? id,

  /// Unique name to identify the origin request policy.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
