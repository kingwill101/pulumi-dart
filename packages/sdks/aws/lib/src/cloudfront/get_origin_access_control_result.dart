// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOriginAccessControl.
class const GetOriginAccessControlResult({
  /// The origin access control ARN.
  final String? arn,

  /// A description of the origin access control.
  final String? description,

  /// Current version of the origin access control's information. For example: `E2QWRUHAPOMQZL`.
  final String? etag,
  final String? id,

  /// A name to identify the origin access control.
  final String? name,

  /// The type of origin that this origin access control is for.
  final String? originAccessControlOriginType,

  /// Specifies which requests CloudFront signs.
  final String? signingBehavior,

  /// The signing protocol of the origin access control, which determines how CloudFront signs (authenticates) requests.
  final String? signingProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'originAccessControlOriginType': ?originAccessControlOriginType,
      'signingBehavior': ?signingBehavior,
      'signingProtocol': ?signingProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      originAccessControlOriginType: pulumi.decodeOptional(
        map['originAccessControlOriginType'],
        pulumi.decodeString,
      ),
      signingBehavior: pulumi.decodeOptional(
        map['signingBehavior'],
        pulumi.decodeString,
      ),
      signingProtocol: pulumi.decodeOptional(
        map['signingProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
