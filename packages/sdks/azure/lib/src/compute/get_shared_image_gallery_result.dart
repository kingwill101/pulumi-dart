// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSharedImageGallery.
class const GetSharedImageGalleryResult({
  /// A description for the Shared Image Gallery.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of Shared Image names within this Shared Image Gallery.
  final List<String>? imageNames,
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags which are assigned to the Shared Image Gallery.
  final Map<String, String>? tags,

  /// The unique name assigned to the Shared Image Gallery.
  final String? uniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'imageNames': ?imageNames,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'uniqueName': ?uniqueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageNames: pulumi.decodeOptional(
        map['imageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueName: pulumi.decodeOptional(map['uniqueName'], pulumi.decodeString),
    );
  }
}
