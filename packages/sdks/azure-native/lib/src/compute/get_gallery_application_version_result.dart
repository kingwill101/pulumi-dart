// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_version_publishing_profile_response.dart';
import 'gallery_application_version_safety_profile_response.dart';
import 'replication_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGalleryApplicationVersion.
class const GetGalleryApplicationVersionResult({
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

  /// The publishing profile of a gallery image version.
  final GalleryApplicationVersionPublishingProfileResponse? publishingProfile,

  /// This is the replication status of the gallery image version.
  final ReplicationStatusResponse? replicationStatus,

  /// The safety profile of the Gallery Application Version.
  final GalleryApplicationVersionSafetyProfileResponse? safetyProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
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
      'safetyProfile': ?safetyProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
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
        GalleryApplicationVersionPublishingProfileResponse.fromMap,
      ),
      replicationStatus: pulumi.decodeNullableObject(
        map['replicationStatus'],
        ReplicationStatusResponse.fromMap,
      ),
      safetyProfile: pulumi.decodeNullableObject(
        map['safetyProfile'],
        GalleryApplicationVersionSafetyProfileResponse.fromMap,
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
    );
  }
}
