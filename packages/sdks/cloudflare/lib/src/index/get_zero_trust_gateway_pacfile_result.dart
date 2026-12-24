// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustGatewayPacfile.
class const GetZeroTrustGatewayPacfileResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,

  /// Actual contents of the PAC file
  final String? contents,
  final String? createdAt,

  /// Detailed description of the PAC file.
  final String? description,

  /// The ID of this resource.
  final String? id,

  /// Name of the PAC file.
  final String? name,
  final String? pacfileId,

  /// URL-friendly version of the PAC file name.
  final String? slug,
  final String? updatedAt,

  /// Unique URL to download the PAC file.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'contents': ?contents,
      'createdAt': ?createdAt,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'pacfileId': ?pacfileId,
      'slug': ?slug,
      'updatedAt': ?updatedAt,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      contents: pulumi.decodeOptional(map['contents'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pacfileId: pulumi.decodeOptional(map['pacfileId'], pulumi.decodeString),
      slug: pulumi.decodeOptional(map['slug'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
