// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_rules.dart';
import 'target_region.dart';

/// {@template pulumi_compute_gallery_in_vmaccess_control_profile_version_args_doc}
/// The set of arguments for GalleryInVMAccessControlProfileVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_gallery_in_vmaccess_control_profile_version_args_doc}
class const GalleryInVMAccessControlProfileVersionArgs({
  /// This property allows you to specify if the requests will be allowed to access the host endpoints. Possible values are: 'Allow', 'Deny'.
  required final pulumi.Input<dynamic> defaultAccess,

  /// If set to true, Virtual Machines deployed from the latest version of the Resource Profile won't use this Profile version.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the gallery inVMAccessControlProfile to be retrieved.
  required final pulumi.Input<String> inVMAccessControlProfileName,

  /// The name of the gallery inVMAccessControlProfile version to be retrieved.
  final pulumi.Input<String?>? inVMAccessControlProfileVersionName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// This property allows you to specify whether the access control rules are in Audit mode, in Enforce mode or Disabled. Possible values are: 'Audit', 'Enforce' or 'Disabled'.
  required final pulumi.Input<dynamic> mode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// This is the Access Control Rules specification for an inVMAccessControlProfile version.
  final pulumi.Input<AccessControlRules?>? rules,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The target regions where the Resource Profile version is going to be replicated to. This property is updatable.
  final pulumi.Input<List<TargetRegion>?>? targetLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAccess': defaultAccess,
      'excludeFromLatest': ?excludeFromLatest,
      'galleryName': galleryName,
      'inVMAccessControlProfileName': inVMAccessControlProfileName,
      'inVMAccessControlProfileVersionName':
          ?inVMAccessControlProfileVersionName,
      'location': ?location,
      'mode': mode,
      'resourceGroupName': resourceGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            AccessControlRules,
            Map<String, dynamic>
          >(rules, (value) => value.toMap()),
      'tags': ?tags,
      'targetLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetLocations,
            (value) =>
                pulumi.Input.encodeList<TargetRegion, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAccess: pulumi.decodeInput(map['defaultAccess'], (value) => value),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      inVMAccessControlProfileName: pulumi.decodeInput(
        map['inVMAccessControlProfileName'],
        pulumi.decodeString,
      ),
      inVMAccessControlProfileVersionName: pulumi.decodeOptionalInput(
        map['inVMAccessControlProfileVersionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalObjectInput(
        map['rules'],
        AccessControlRules.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetLocations: pulumi.decodeOptionalInput(
        map['targetLocations'],
        (value) => pulumi.decodeObjectList(value, TargetRegion.fromMap),
      ),
    );
  }
}
