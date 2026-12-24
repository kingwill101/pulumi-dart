// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OriginAccessControl resources.
class const OriginAccessControlState({
  /// The Origin Access Control ARN.
  final pulumi.Input<String?>? arn,

  /// The description of the Origin Access Control. Defaults to "Managed by Pulumi" if omitted.
  final pulumi.Input<String?>? description,

  /// The current version of this Origin Access Control.
  final pulumi.Input<String?>? etag,

  /// A name that identifies the Origin Access Control.
  final pulumi.Input<String?>? name,

  /// The type of origin that this Origin Access Control is for. Valid values are `lambda`, `mediapackagev2`, `mediastore`, and `s3`.
  final pulumi.Input<String?>? originAccessControlOriginType,

  /// Specifies which requests CloudFront signs. Specify `always` for the most common use case. Allowed values: `always`, `always-amz-auth`, `never`, and `no-override`. `always-amz-auth` is supported only for Lambda Web Function origins, and is the only value those origins support.
  final pulumi.Input<String?>? signingBehavior,

  /// Determines how CloudFront signs (authenticates) requests. Valid values are `sigv4` and `sigv4a`.
  final pulumi.Input<String?>? signingProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'etag': ?etag,
      'name': ?name,
      'originAccessControlOriginType': ?originAccessControlOriginType,
      'signingBehavior': ?signingBehavior,
      'signingProtocol': ?signingProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originAccessControlOriginType: pulumi.decodeOptionalInput(
        map['originAccessControlOriginType'],
        pulumi.decodeString,
      ),
      signingBehavior: pulumi.decodeOptionalInput(
        map['signingBehavior'],
        pulumi.decodeString,
      ),
      signingProtocol: pulumi.decodeOptionalInput(
        map['signingProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
