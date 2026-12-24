// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_origin_access_identity_get_origin_access_identity_args_doc}
/// Arguments for getOriginAccessIdentity.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_origin_access_identity_get_origin_access_identity_args_doc}
class const GetOriginAccessIdentityArgs({
  /// The identifier for the origin access identity. For example: `E1ZAKK699EOLAL`.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
