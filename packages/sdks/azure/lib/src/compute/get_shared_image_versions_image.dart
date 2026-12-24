// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shared_image_versions_image_target_region.dart';

class const GetSharedImageVersionsImage({
  /// Is this Image Version excluded from the `latest` filter?
  required final pulumi.Input<bool> excludeFromLatest,

  /// The ID of this Shared Image Version.
  required final pulumi.Input<String> id,

  /// The supported Azure location where the Shared Image Gallery exists.
  required final pulumi.Input<String> location,

  /// The ID of the Managed Image which was the source of this Shared Image Version.
  required final pulumi.Input<String> managedImageId,

  /// The Azure Region in which this Image Version exists.
  required final pulumi.Input<String> name,

  /// A mapping of tags assigned to the Shared Image.
  required final pulumi.Input<Map<String, String>> tags,

  /// One or more `targetRegion` blocks as documented below.
  required final pulumi.Input<List<GetSharedImageVersionsImageTargetRegion>>
  targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeFromLatest': excludeFromLatest,
      'id': id,
      'location': location,
      'managedImageId': managedImageId,
      'name': name,
      'tags': tags,
      'targetRegions':
          pulumi.Input.mapInputValue<
            List<GetSharedImageVersionsImageTargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSharedImageVersionsImageTargetRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeFromLatest: pulumi.decodeInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      managedImageId: pulumi.decodeInput(
        map['managedImageId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRegions: pulumi.decodeInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSharedImageVersionsImageTargetRegion.fromMap,
        ),
      ),
    );
  }
}
