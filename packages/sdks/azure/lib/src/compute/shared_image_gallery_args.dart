// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_image_gallery_sharing.dart';

/// {@template pulumi_compute_shared_image_gallery_shared_image_gallery_args_doc}
/// The set of arguments for SharedImageGallery.
/// {@endtemplate}
/// {@macro pulumi_compute_shared_image_gallery_shared_image_gallery_args_doc}
class const SharedImageGalleryArgs({
  /// A description for this Shared Image Gallery.
  final pulumi.Input<String?>? description,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Shared Image Gallery. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Shared Image Gallery. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `sharing` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<SharedImageGallerySharing?>? sharing,

  /// A mapping of tags to assign to the Shared Image Gallery.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sharing':
          ?pulumi.Input.mapOptionalInputValue<
            SharedImageGallerySharing,
            Map<String, dynamic>
          >(sharing, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharing: pulumi.decodeOptionalObjectInput(
        map['sharing'],
        SharedImageGallerySharing.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
