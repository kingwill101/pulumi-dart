// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_origin_access_control_get_origin_access_control_args_doc}
/// Arguments for getOriginAccessControl.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_origin_access_control_get_origin_access_control_args_doc}
class const GetOriginAccessControlArgs({
  /// The identifier for the origin access control settings. For example: `E2T5VTFBZJ3BJB`.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
