// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistryImage.
class const GetRegistryImageResult({
  final String? digest,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The URL at which the image can be accessed.
  final String? imageUrl,
  final String? name,
  final String? project,
  final String? region,
  final String? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'id': ?id,
      'imageUrl': ?imageUrl,
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptional(map['digest'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageUrl: pulumi.decodeOptional(map['imageUrl'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
    );
  }
}
