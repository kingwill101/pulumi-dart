// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getDisk.
class const GetDiskResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the disk.
  final String? createdDate,

  /// When backed by a blob, the name of the VHD blob without extension.
  final String? diskBlobName,

  /// The size of the disk in Gibibytes.
  final int? diskSizeGiB,

  /// The storage type for the disk (i.e. Standard, Premium).
  final String? diskType,

  /// When backed by a blob, the URI of underlying blob.
  final String? diskUri,

  /// The host caching policy of the disk (i.e. None, ReadOnly, ReadWrite).
  final String? hostCaching,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The resource ID of the VM to which this disk is leased.
  final String? leasedByLabVmId,

  /// The geo-location where the resource lives
  final String? location,

  /// When backed by managed disk, this is the ID of the compute disk resource.
  final String? managedDiskId,

  /// The name of the resource
  final String? name,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// When backed by a blob, the storage account where the blob is.
  final String? storageAccountId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'diskBlobName': ?diskBlobName,
      'diskSizeGiB': ?diskSizeGiB,
      'diskType': ?diskType,
      'diskUri': ?diskUri,
      'hostCaching': ?hostCaching,
      'id': ?id,
      'leasedByLabVmId': ?leasedByLabVmId,
      'location': ?location,
      'managedDiskId': ?managedDiskId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'storageAccountId': ?storageAccountId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      diskBlobName: pulumi.decodeOptional(
        map['diskBlobName'],
        pulumi.decodeString,
      ),
      diskSizeGiB: pulumi.decodeOptional(map['diskSizeGiB'], pulumi.decodeInt),
      diskType: pulumi.decodeOptional(map['diskType'], pulumi.decodeString),
      diskUri: pulumi.decodeOptional(map['diskUri'], pulumi.decodeString),
      hostCaching: pulumi.decodeOptional(
        map['hostCaching'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      leasedByLabVmId: pulumi.decodeOptional(
        map['leasedByLabVmId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedDiskId: pulumi.decodeOptional(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
