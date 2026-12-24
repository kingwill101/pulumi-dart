// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lab_announcement_properties.dart';
import 'lab_support_properties.dart';

/// {@template pulumi_devtestlab_lab_args_doc}
/// The set of arguments for Lab.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_lab_args_doc}
class LabArgs {
  /// The properties of any lab announcement associated with this lab
  final pulumi.Input<LabAnnouncementProperties?>? announcement;

  /// The access rights to be granted to the user when provisioning an environment
  final pulumi.Input<dynamic>? environmentPermission;

  /// Extended properties of the lab used for experimental features
  final pulumi.Input<Map<String, String>?>? extendedProperties;

  /// Type of storage used by the lab. It can be either Premium or Standard. Default is Premium.
  final pulumi.Input<dynamic>? labStorageType;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The ordered list of artifact resource IDs that should be applied on all Linux VM creations by default, prior to the artifacts specified by the user.
  final pulumi.Input<List<String>?>? mandatoryArtifactsResourceIdsLinux;

  /// The ordered list of artifact resource IDs that should be applied on all Windows VM creations by default, prior to the artifacts specified by the user.
  final pulumi.Input<List<String>?>? mandatoryArtifactsResourceIdsWindows;

  /// The name of the lab.
  final pulumi.Input<String?>? name;

  /// The setting to enable usage of premium data disks.
  /// When its value is 'Enabled', creation of standard or premium data disks is allowed.
  /// When its value is 'Disabled', only creation of standard data disks is allowed.
  final pulumi.Input<dynamic>? premiumDataDisks;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The properties of any lab support message associated with this lab
  final pulumi.Input<LabSupportProperties?>? support;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [LabArgs].
  /// [announcement] The properties of any lab announcement associated with this lab
  /// [environmentPermission] The access rights to be granted to the user when provisioning an environment
  /// [extendedProperties] Extended properties of the lab used for experimental features
  /// [labStorageType] Type of storage used by the lab. It can be either Premium or Standard. Default is Premium.
  /// [location] The geo-location where the resource lives
  /// [mandatoryArtifactsResourceIdsLinux] The ordered list of artifact resource IDs that should be applied on all Linux VM creations by default, prior to the artifacts specified by the user.
  /// [mandatoryArtifactsResourceIdsWindows] The ordered list of artifact resource IDs that should be applied on all Windows VM creations by default, prior to the artifacts specified by the user.
  /// [name] The name of the lab.
  /// [premiumDataDisks] The setting to enable usage of premium data disks.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [support] The properties of any lab support message associated with this lab
  /// [tags] Resource tags.
  new({
    this.announcement,
    this.environmentPermission,
    this.extendedProperties,
    pulumi.Input<dynamic>? labStorageType,
    this.location,
    this.mandatoryArtifactsResourceIdsLinux,
    this.mandatoryArtifactsResourceIdsWindows,
    this.name,
    this.premiumDataDisks,
    required this.resourceGroupName,
    this.support,
    this.tags,
  }) : labStorageType = labStorageType ?? pulumi.Input.fromValue('Premium');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'announcement':
          ?pulumi.Input.mapOptionalInputValue<
            LabAnnouncementProperties,
            Map<String, dynamic>
          >(announcement, (value) => value.toMap()),
      'environmentPermission': ?environmentPermission,
      'extendedProperties': ?extendedProperties,
      'labStorageType': ?labStorageType,
      'location': ?location,
      'mandatoryArtifactsResourceIdsLinux': ?mandatoryArtifactsResourceIdsLinux,
      'mandatoryArtifactsResourceIdsWindows':
          ?mandatoryArtifactsResourceIdsWindows,
      'name': ?name,
      'premiumDataDisks': ?premiumDataDisks,
      'resourceGroupName': resourceGroupName,
      'support':
          ?pulumi.Input.mapOptionalInputValue<
            LabSupportProperties,
            Map<String, dynamic>
          >(support, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      announcement: pulumi.decodeOptionalObjectInput(
        map['announcement'],
        LabAnnouncementProperties.fromMap,
      ),
      environmentPermission: pulumi.decodeOptionalInput(
        map['environmentPermission'],
        (value) => value,
      ),
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labStorageType: pulumi.decodeOptionalInput(
        map['labStorageType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mandatoryArtifactsResourceIdsLinux: pulumi.decodeOptionalInput(
        map['mandatoryArtifactsResourceIdsLinux'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mandatoryArtifactsResourceIdsWindows: pulumi.decodeOptionalInput(
        map['mandatoryArtifactsResourceIdsWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      premiumDataDisks: pulumi.decodeOptionalInput(
        map['premiumDataDisks'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      support: pulumi.decodeOptionalObjectInput(
        map['support'],
        LabSupportProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
