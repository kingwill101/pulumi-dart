// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_origin_access_control_origin_access_control_args_doc}
/// The set of arguments for OriginAccessControl.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_origin_access_control_origin_access_control_args_doc}
class const OriginAccessControlArgs({
  /// The description of the Origin Access Control. Defaults to "Managed by Pulumi" if omitted.
  final pulumi.Input<String?>? description,

  /// A name that identifies the Origin Access Control.
  final pulumi.Input<String?>? name,

  /// The type of origin that this Origin Access Control is for. Valid values are `lambda`, `mediapackagev2`, `mediastore`, and `s3`.
  required final pulumi.Input<String> originAccessControlOriginType,

  /// Specifies which requests CloudFront signs. Specify `always` for the most common use case. Allowed values: `always`, `always-amz-auth`, `never`, and `no-override`. `always-amz-auth` is supported only for Lambda Web Function origins, and is the only value those origins support.
  required final pulumi.Input<String> signingBehavior,

  /// Determines how CloudFront signs (authenticates) requests. Valid values are `sigv4` and `sigv4a`.
  required final pulumi.Input<String> signingProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'originAccessControlOriginType': originAccessControlOriginType,
      'signingBehavior': signingBehavior,
      'signingProtocol': signingProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originAccessControlOriginType: pulumi.decodeInput(
        map['originAccessControlOriginType'],
        pulumi.decodeString,
      ),
      signingBehavior: pulumi.decodeInput(
        map['signingBehavior'],
        pulumi.decodeString,
      ),
      signingProtocol: pulumi.decodeInput(
        map['signingProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
