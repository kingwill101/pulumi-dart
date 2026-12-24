// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomImage resources.
class const CustomImageState({
  /// A time value given in ISO8601 combined date and time format that represents when the image was created.
  final pulumi.Input<String?>? createdAt,

  /// An optional description for the image.
  final pulumi.Input<String?>? description,

  /// An optional distribution name for the image. Valid values are documented [here](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Images/operation/images_create_custom)
  final pulumi.Input<String?>? distribution,

  /// A unique number that can be used to identify and reference a specific image.
  final pulumi.Input<int?>? imageId,

  /// The minimum disk size in GB required for a Droplet to use this image.
  final pulumi.Input<int?>? minDiskSize,

  /// A name for the Custom Image.
  final pulumi.Input<String?>? name,

  /// Indicates whether the image in question is public or not.
  final pulumi.Input<bool?>? public,

  /// A list of regions. (Currently only one is supported).
  final pulumi.Input<List<String>?>? regions,

  /// The size of the image in gigabytes.
  final pulumi.Input<double?>? sizeGigabytes,

  /// A uniquely identifying string for each image.
  final pulumi.Input<String?>? slug,

  /// A status string indicating the state of a custom image.
  final pulumi.Input<String?>? status,

  /// A list of optional tags for the image.
  final pulumi.Input<List<String>?>? tags,

  /// Describes the kind of image.
  final pulumi.Input<String?>? type,

  /// A URL from which the custom Linux virtual machine image may be retrieved.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'distribution': ?distribution,
      'imageId': ?imageId,
      'minDiskSize': ?minDiskSize,
      'name': ?name,
      'public': ?public,
      'regions': ?regions,
      'sizeGigabytes': ?sizeGigabytes,
      'slug': ?slug,
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeInt),
      minDiskSize: pulumi.decodeOptionalInput(
        map['minDiskSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeGigabytes: pulumi.decodeOptionalInput(
        map['sizeGigabytes'],
        pulumi.decodeNumber,
      ),
      slug: pulumi.decodeOptionalInput(map['slug'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
