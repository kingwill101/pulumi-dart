// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_version_manage_action.dart';
import 'gallery_application_version_source.dart';
import 'gallery_application_version_target_region.dart';

/// {@template pulumi_compute_gallery_application_version_gallery_application_version_args_doc}
/// The set of arguments for GalleryApplicationVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_application_version_gallery_application_version_args_doc}
class const GalleryApplicationVersionArgs({
  /// Specifies the name of the config file on the VM. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? configFile,

  /// Should the Gallery Application reports health. Defaults to `false`.
  final pulumi.Input<bool?>? enableHealthCheck,

  /// The end of life date in RFC3339 format of the Gallery Application Version.
  final pulumi.Input<String?>? endOfLifeDate,

  /// Should the Gallery Application Version be excluded from the `latest` filter? If set to `true` this Gallery Application Version won't be returned for the `latest` version. Defaults to `false`.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The ID of the Gallery Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> galleryApplicationId,

  /// The Azure Region where the Gallery Application Version exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `manageAction` block as defined below.
  required final pulumi.Input<GalleryApplicationVersionManageAction>
  manageAction,

  /// The version name of the Gallery Application Version, such as `1.0.0`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the package file on the VM. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? packageFile,

  /// A `source` block as defined below.
  required final pulumi.Input<GalleryApplicationVersionSource> source,

  /// A mapping of tags to assign to the Gallery Application Version.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more `targetRegion` blocks as defined below.
  required final pulumi.Input<List<GalleryApplicationVersionTargetRegion>>
  targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configFile': ?configFile,
      'enableHealthCheck': ?enableHealthCheck,
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'galleryApplicationId': galleryApplicationId,
      'location': ?location,
      'manageAction':
          pulumi.Input.mapInputValue<
            GalleryApplicationVersionManageAction,
            Map<String, dynamic>
          >(manageAction, (value) => value.toMap()),
      'name': ?name,
      'packageFile': ?packageFile,
      'source':
          pulumi.Input.mapInputValue<
            GalleryApplicationVersionSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'targetRegions':
          pulumi.Input.mapInputValue<
            List<GalleryApplicationVersionTargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryApplicationVersionTargetRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configFile: pulumi.decodeOptionalInput(
        map['configFile'],
        pulumi.decodeString,
      ),
      enableHealthCheck: pulumi.decodeOptionalInput(
        map['enableHealthCheck'],
        pulumi.decodeBool,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      galleryApplicationId: pulumi.decodeInput(
        map['galleryApplicationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manageAction: pulumi.decodeObjectInput(
        map['manageAction'],
        GalleryApplicationVersionManageAction.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageFile: pulumi.decodeOptionalInput(
        map['packageFile'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        GalleryApplicationVersionSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRegions: pulumi.decodeInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationVersionTargetRegion.fromMap,
        ),
      ),
    );
  }
}
