// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustGatewayPacfile resources.
class const ZeroTrustGatewayPacfileState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Actual contents of the PAC file
  final pulumi.Input<String?>? contents,
  final pulumi.Input<String?>? createdAt,

  /// Detailed description of the PAC file.
  final pulumi.Input<String?>? description,

  /// Name of the PAC file.
  final pulumi.Input<String?>? name,

  /// URL-friendly version of the PAC file name. If not provided, it will be auto-generated
  final pulumi.Input<String?>? slug,
  final pulumi.Input<String?>? updatedAt,

  /// Unique URL to download the PAC file.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'contents': ?contents,
      'createdAt': ?createdAt,
      'description': ?description,
      'name': ?name,
      'slug': ?slug,
      'updatedAt': ?updatedAt,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      contents: pulumi.decodeOptionalInput(
        map['contents'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      slug: pulumi.decodeOptionalInput(map['slug'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
