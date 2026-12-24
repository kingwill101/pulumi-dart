// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_script_properties.dart';

/// {@template pulumi_compute_gallery_script_args_doc}
/// The set of arguments for GalleryScript.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_script_args_doc}
class const GalleryScriptArgs({
  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the gallery Script Definition to be retrieved.
  final pulumi.Input<String?>? galleryScriptName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Describes the properties of a gallery Script Definition.
  final pulumi.Input<GalleryScriptProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'galleryScriptName': ?galleryScriptName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryScriptProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      galleryScriptName: pulumi.decodeOptionalInput(
        map['galleryScriptName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GalleryScriptProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
