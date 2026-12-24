// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImage({
  /// When the image was created
  required final pulumi.Input<String> created,

  /// a description of the image
  required final pulumi.Input<String> description,

  /// The name of the distribution of the OS of the image.
  required final pulumi.Input<String> distribution,

  /// Any applicable error message pertaining to the image
  required final pulumi.Input<String> errorMessage,

  /// The ID of the image.
  required final pulumi.Input<int> id,

  /// The id of the image (legacy parameter).
  required final pulumi.Input<String> image,

  /// The minimum 'disk' required for the image.
  required final pulumi.Input<int> minDiskSize,

  /// The name of the image.
  required final pulumi.Input<String> name,

  /// Is image a public image or not. Public images represent
  /// Linux distributions or One-Click Applications, while non-public images represent
  /// snapshots and backups and are only available within your account.
  required final pulumi.Input<bool> private,

  /// A set of the regions that the image is available in.
  required final pulumi.Input<List<String>> regions,

  /// The size of the image in GB.
  required final pulumi.Input<double> sizeGigabytes,

  /// Unique text identifier of the image.
  required final pulumi.Input<String> slug,

  /// Current status of the image
  required final pulumi.Input<String> status,

  /// A set of tags applied to the image
  required final pulumi.Input<List<String>> tags,

  /// Type of the image.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'description': description,
      'distribution': distribution,
      'errorMessage': errorMessage,
      'id': id,
      'image': image,
      'minDiskSize': minDiskSize,
      'name': name,
      'private': private,
      'regions': regions,
      'sizeGigabytes': sizeGigabytes,
      'slug': slug,
      'status': status,
      'tags': tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      distribution: pulumi.decodeInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      minDiskSize: pulumi.decodeInput(map['minDiskSize'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      private: pulumi.decodeInput(map['private'], pulumi.decodeBool),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeGigabytes: pulumi.decodeInput(
        map['sizeGigabytes'],
        pulumi.decodeNumber,
      ),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
