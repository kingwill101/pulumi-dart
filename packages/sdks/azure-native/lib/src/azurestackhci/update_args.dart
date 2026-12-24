// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_prerequisite.dart';

/// {@template pulumi_azurestackhci_update_args_doc}
/// The set of arguments for Update.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_update_args_doc}
class const UpdateArgs({
  /// Extensible KV pairs serialized as a string. This is currently used to report the stamp OEM family and hardware model information when an update is flagged as Invalid for the stamp based on OEM type.
  final pulumi.Input<String?>? additionalProperties,

  /// Indicates the way the update content can be downloaded.
  final pulumi.Input<dynamic>? availabilityType,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Description of the update.
  final pulumi.Input<String?>? description,

  /// Display name of the Update
  final pulumi.Input<String?>? displayName,

  /// Last time the package-specific checks were run.
  final pulumi.Input<String?>? healthCheckDate,

  /// Date that the update was installed.
  final pulumi.Input<String?>? installedDate,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Minimum Sbe Version of the update.
  final pulumi.Input<String?>? minSbeVersionRequired,

  /// Brief message with instructions for updates of AvailabilityType Notify.
  final pulumi.Input<String?>? notifyMessage,

  /// Path where the update package is available.
  final pulumi.Input<String?>? packagePath,

  /// Size of the package. This value is a combination of the size from update metadata and size of the payload that results from the live scan operation for OS update content.
  final pulumi.Input<double?>? packageSizeInMb,

  /// Customer-visible type of the update.
  final pulumi.Input<String?>? packageType,

  /// If update State is HasPrerequisite, this property contains an array of objects describing prerequisite updates before installing this update. Otherwise, it is empty.
  final pulumi.Input<List<UpdatePrerequisite>?>? prerequisites,

  /// Progress percentage of ongoing operation. Currently this property is only valid when the update is in the Downloading state, where it maps to how much of the update content has been downloaded.
  final pulumi.Input<double?>? progressPercentage,

  /// Publisher of the update package.
  final pulumi.Input<String?>? publisher,

  /// Link to release notes for the update.
  final pulumi.Input<String?>? releaseLink,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// State of the update as it relates to this stamp.
  final pulumi.Input<dynamic>? state,

  /// The name of the Update
  final pulumi.Input<String?>? updateName,

  /// Version of the update.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'availabilityType': ?availabilityType,
      'clusterName': clusterName,
      'description': ?description,
      'displayName': ?displayName,
      'healthCheckDate': ?healthCheckDate,
      'installedDate': ?installedDate,
      'location': ?location,
      'minSbeVersionRequired': ?minSbeVersionRequired,
      'notifyMessage': ?notifyMessage,
      'packagePath': ?packagePath,
      'packageSizeInMb': ?packageSizeInMb,
      'packageType': ?packageType,
      'prerequisites':
          ?pulumi.Input.mapOptionalInputValue<
            List<UpdatePrerequisite>,
            List<Map<String, dynamic>>
          >(
            prerequisites,
            (value) =>
                pulumi.Input.encodeList<
                  UpdatePrerequisite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'progressPercentage': ?progressPercentage,
      'publisher': ?publisher,
      'releaseLink': ?releaseLink,
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'updateName': ?updateName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        pulumi.decodeString,
      ),
      availabilityType: pulumi.decodeOptionalInput(
        map['availabilityType'],
        (value) => value,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthCheckDate: pulumi.decodeOptionalInput(
        map['healthCheckDate'],
        pulumi.decodeString,
      ),
      installedDate: pulumi.decodeOptionalInput(
        map['installedDate'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minSbeVersionRequired: pulumi.decodeOptionalInput(
        map['minSbeVersionRequired'],
        pulumi.decodeString,
      ),
      notifyMessage: pulumi.decodeOptionalInput(
        map['notifyMessage'],
        pulumi.decodeString,
      ),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        pulumi.decodeString,
      ),
      packageSizeInMb: pulumi.decodeOptionalInput(
        map['packageSizeInMb'],
        pulumi.decodeNumber,
      ),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      prerequisites: pulumi.decodeOptionalInput(
        map['prerequisites'],
        (value) => pulumi.decodeObjectList(value, UpdatePrerequisite.fromMap),
      ),
      progressPercentage: pulumi.decodeOptionalInput(
        map['progressPercentage'],
        pulumi.decodeNumber,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      releaseLink: pulumi.decodeOptionalInput(
        map['releaseLink'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      updateName: pulumi.decodeOptionalInput(
        map['updateName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
