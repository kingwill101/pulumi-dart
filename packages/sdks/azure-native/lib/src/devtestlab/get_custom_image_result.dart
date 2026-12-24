// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_image_properties_custom_response.dart';
import 'custom_image_properties_from_plan_response.dart';
import 'custom_image_properties_from_vm_response.dart';
import 'data_disk_storage_type_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCustomImage.
class const GetCustomImageResult({
  /// The author of the custom image.
  final String? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the custom image.
  final String? creationDate,

  /// Storage information about the plan related to this custom image
  final CustomImagePropertiesFromPlanResponse? customImagePlan,

  /// Storage information about the data disks present in the custom image
  final List<DataDiskStorageTypeInfoResponse>? dataDiskStorageInfo,

  /// The description of the custom image.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Whether or not the custom images underlying offer/plan has been enabled for programmatic deployment
  final bool? isPlanAuthorized,

  /// The geo-location where the resource lives
  final String? location,

  /// The Managed Image Id backing the custom image.
  final String? managedImageId,

  /// The Managed Snapshot Id backing the custom image.
  final String? managedSnapshotId,

  /// The name of the resource
  final String? name,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,

  /// The VHD from which the image is to be created.
  final CustomImagePropertiesCustomResponse? vhd,

  /// The virtual machine from which the image is to be created.
  final CustomImagePropertiesFromVmResponse? vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'customImagePlan': ?customImagePlan?.toMap(),
      'dataDiskStorageInfo': ?switch (dataDiskStorageInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DataDiskStorageTypeInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'isPlanAuthorized': ?isPlanAuthorized,
      'location': ?location,
      'managedImageId': ?managedImageId,
      'managedSnapshotId': ?managedSnapshotId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
      'vhd': ?vhd?.toMap(),
      'vm': ?vm?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customImagePlan: pulumi.decodeNullableObject(
        map['customImagePlan'],
        CustomImagePropertiesFromPlanResponse.fromMap,
      ),
      dataDiskStorageInfo: pulumi.decodeOptional(
        map['dataDiskStorageInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          DataDiskStorageTypeInfoResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isPlanAuthorized: pulumi.decodeOptional(
        map['isPlanAuthorized'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedImageId: pulumi.decodeOptional(
        map['managedImageId'],
        pulumi.decodeString,
      ),
      managedSnapshotId: pulumi.decodeOptional(
        map['managedSnapshotId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
      vhd: pulumi.decodeNullableObject(
        map['vhd'],
        CustomImagePropertiesCustomResponse.fromMap,
      ),
      vm: pulumi.decodeNullableObject(
        map['vm'],
        CustomImagePropertiesFromVmResponse.fromMap,
      ),
    );
  }
}
