// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// Description of the image.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageId,

  /// Name of the image.
  final String? name,

  /// Operating system that the image is running. Valid values are `WINDOWS` and `LINUX`.
  final String? operatingSystemType,
  final String? region,

  /// Whether the image is running on dedicated hardware. When Bring Your Own License (BYOL) is enabled, this value is set to `DEDICATED`. For more information, see [Bring Your Own Windows Desktop Images](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
  final String? requiredTenancy,

  /// Status of the image.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'imageId': ?imageId,
      'name': ?name,
      'operatingSystemType': ?operatingSystemType,
      'region': ?region,
      'requiredTenancy': ?requiredTenancy,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatingSystemType: pulumi.decodeOptional(
        map['operatingSystemType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requiredTenancy: pulumi.decodeOptional(
        map['requiredTenancy'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
