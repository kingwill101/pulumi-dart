// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_image_version_publishing_profile_response.dart';
import 'gallery_image_version_safety_profile_response.dart';
import 'gallery_image_version_storage_profile_response.dart';
import 'image_version_security_profile_response.dart';
import 'replication_status_response.dart';
import 'system_data_response.dart';
import 'validations_profile_response.dart';

/// Result data returned by getGalleryImageVersion.
class const GetGalleryImageVersionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The publishing profile of a gallery image Version.
  final GalleryImageVersionPublishingProfileResponse? publishingProfile,

  /// This is the replication status of the gallery image version.
  final ReplicationStatusResponse? replicationStatus,

  /// Indicates if this is a soft-delete resource restoration request.
  final bool? restore,

  /// This is the safety profile of the Gallery Image Version.
  final GalleryImageVersionSafetyProfileResponse? safetyProfile,

  /// The security profile of a gallery image version
  final ImageVersionSecurityProfileResponse? securityProfile,

  /// This is the storage profile of a Gallery Image Version.
  final GalleryImageVersionStorageProfileResponse? storageProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// This is the validations profile of a Gallery Image Version.
  final ValidationsProfileResponse? validationsProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publishingProfile': ?publishingProfile?.toMap(),
      'replicationStatus': ?replicationStatus?.toMap(),
      'restore': ?restore,
      'safetyProfile': ?safetyProfile?.toMap(),
      'securityProfile': ?securityProfile?.toMap(),
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'validationsProfile': ?validationsProfile?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishingProfile: pulumi.decodeNullableObject(
        map['publishingProfile'],
        GalleryImageVersionPublishingProfileResponse.fromMap,
      ),
      replicationStatus: pulumi.decodeNullableObject(
        map['replicationStatus'],
        ReplicationStatusResponse.fromMap,
      ),
      restore: pulumi.decodeOptional(map['restore'], pulumi.decodeBool),
      safetyProfile: pulumi.decodeNullableObject(
        map['safetyProfile'],
        GalleryImageVersionSafetyProfileResponse.fromMap,
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        ImageVersionSecurityProfileResponse.fromMap,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        GalleryImageVersionStorageProfileResponse.fromMap,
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
      validationsProfile: pulumi.decodeNullableObject(
        map['validationsProfile'],
        ValidationsProfileResponse.fromMap,
      ),
    );
  }
}
