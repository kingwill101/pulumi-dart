// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'update_prerequisite_response.dart';

/// Result data returned by getUpdate.
class const GetUpdateResult({
  /// Extensible KV pairs serialized as a string. This is currently used to report the stamp OEM family and hardware model information when an update is flagged as Invalid for the stamp based on OEM type.
  final String? additionalProperties,

  /// Indicates the way the update content can be downloaded.
  final String? availabilityType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the update.
  final String? description,

  /// Display name of the Update
  final String? displayName,

  /// Last time the package-specific checks were run.
  final String? healthCheckDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Date that the update was installed.
  final String? installedDate,

  /// The geo-location where the resource lives
  final String? location,

  /// Minimum Sbe Version of the update.
  final String? minSbeVersionRequired,

  /// The name of the resource
  final String? name,

  /// Brief message with instructions for updates of AvailabilityType Notify.
  final String? notifyMessage,

  /// Path where the update package is available.
  final String? packagePath,

  /// Size of the package. This value is a combination of the size from update metadata and size of the payload that results from the live scan operation for OS update content.
  final double? packageSizeInMb,

  /// Customer-visible type of the update.
  final String? packageType,

  /// If update State is HasPrerequisite, this property contains an array of objects describing prerequisite updates before installing this update. Otherwise, it is empty.
  final List<UpdatePrerequisiteResponse>? prerequisites,

  /// Progress percentage of ongoing operation. Currently this property is only valid when the update is in the Downloading state, where it maps to how much of the update content has been downloaded.
  final double? progressPercentage,

  /// Provisioning state of the Updates proxy resource.
  final String? provisioningState,

  /// Publisher of the update package.
  final String? publisher,

  /// Link to release notes for the update.
  final String? releaseLink,

  /// State of the update as it relates to this stamp.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the update.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'availabilityType': ?availabilityType,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'healthCheckDate': ?healthCheckDate,
      'id': ?id,
      'installedDate': ?installedDate,
      'location': ?location,
      'minSbeVersionRequired': ?minSbeVersionRequired,
      'name': ?name,
      'notifyMessage': ?notifyMessage,
      'packagePath': ?packagePath,
      'packageSizeInMb': ?packageSizeInMb,
      'packageType': ?packageType,
      'prerequisites': ?switch (prerequisites) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UpdatePrerequisiteResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'progressPercentage': ?progressPercentage,
      'provisioningState': ?provisioningState,
      'publisher': ?publisher,
      'releaseLink': ?releaseLink,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptional(
        map['additionalProperties'],
        pulumi.decodeString,
      ),
      availabilityType: pulumi.decodeOptional(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthCheckDate: pulumi.decodeOptional(
        map['healthCheckDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      installedDate: pulumi.decodeOptional(
        map['installedDate'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minSbeVersionRequired: pulumi.decodeOptional(
        map['minSbeVersionRequired'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifyMessage: pulumi.decodeOptional(
        map['notifyMessage'],
        pulumi.decodeString,
      ),
      packagePath: pulumi.decodeOptional(
        map['packagePath'],
        pulumi.decodeString,
      ),
      packageSizeInMb: pulumi.decodeOptional(
        map['packageSizeInMb'],
        pulumi.decodeNumber,
      ),
      packageType: pulumi.decodeOptional(
        map['packageType'],
        pulumi.decodeString,
      ),
      prerequisites: pulumi.decodeOptional(
        map['prerequisites'],
        (value) =>
            pulumi.decodeObjectList(value, UpdatePrerequisiteResponse.fromMap),
      ),
      progressPercentage: pulumi.decodeOptional(
        map['progressPercentage'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      releaseLink: pulumi.decodeOptional(
        map['releaseLink'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
