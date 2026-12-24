// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// When the image was created
  final String? created,
  final String? description,

  /// The name of the distribution of the OS of the image.
  final String? distribution,

  /// Any applicable error message pertaining to the image
  final String? errorMessage,

  /// The ID of the image.
  final int? id,

  /// The id of the image (legacy parameter).
  final String? image,

  /// The minimum 'disk' required for the image.
  final int? minDiskSize,

  /// The name of the image.
  final String? name,

  /// Is image a public image or not. Public images represent
  /// Linux distributions or One-Click Applications, while non-public images represent
  /// snapshots and backups and are only available within your account.
  final bool? private,

  /// A set of the regions that the image is available in.
  final List<String>? regions,

  /// The size of the image in GB.
  final double? sizeGigabytes,

  /// Unique text identifier of the image.
  final String? slug,
  final String? source,

  /// Current status of the image
  final String? status,

  /// A set of tags applied to the image
  final List<String>? tags,

  /// Type of the image.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'description': ?description,
      'distribution': ?distribution,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'image': ?image,
      'minDiskSize': ?minDiskSize,
      'name': ?name,
      'private': ?private,
      'regions': ?regions,
      'sizeGigabytes': ?sizeGigabytes,
      'slug': ?slug,
      'source': ?source,
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptional(
        map['distribution'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      minDiskSize: pulumi.decodeOptional(map['minDiskSize'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      private: pulumi.decodeOptional(map['private'], pulumi.decodeBool),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeGigabytes: pulumi.decodeOptional(
        map['sizeGigabytes'],
        pulumi.decodeNumber,
      ),
      slug: pulumi.decodeOptional(map['slug'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
