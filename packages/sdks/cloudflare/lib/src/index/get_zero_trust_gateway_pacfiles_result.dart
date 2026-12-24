// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPacfilesResult({
  required final pulumi.Input<String> createdAt,

  /// Detailed description of the PAC file.
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> id,

  /// Name of the PAC file.
  required final pulumi.Input<String> name,

  /// URL-friendly version of the PAC file name.
  required final pulumi.Input<String> slug,
  required final pulumi.Input<String> updatedAt,

  /// Unique URL to download the PAC file.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'name': name,
      'slug': slug,
      'updatedAt': updatedAt,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
