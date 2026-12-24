// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_identifier_response.dart';
import 'gallery_identity_response.dart';
import 'sharing_profile_response.dart';
import 'sharing_status_response.dart';
import 'soft_delete_policy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGallery.
class const GetGalleryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of this Shared Image Gallery resource. This property is updatable.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Describes the gallery unique name.
  final GalleryIdentifierResponse? identifier,

  /// The identity of the gallery, if configured.
  final GalleryIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Profile for gallery sharing to subscription or tenant
  final SharingProfileResponse? sharingProfile,

  /// Sharing status of current gallery.
  final SharingStatusResponse? sharingStatus,

  /// Contains information about the soft deletion policy of the gallery.
  final SoftDeletePolicyResponse? softDeletePolicy,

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
      'description': ?description,
      'id': ?id,
      'identifier': ?identifier?.toMap(),
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sharingProfile': ?sharingProfile?.toMap(),
      'sharingStatus': ?sharingStatus?.toMap(),
      'softDeletePolicy': ?softDeletePolicy?.toMap(),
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeNullableObject(
        map['identifier'],
        GalleryIdentifierResponse.fromMap,
      ),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        GalleryIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sharingProfile: pulumi.decodeNullableObject(
        map['sharingProfile'],
        SharingProfileResponse.fromMap,
      ),
      sharingStatus: pulumi.decodeNullableObject(
        map['sharingStatus'],
        SharingStatusResponse.fromMap,
      ),
      softDeletePolicy: pulumi.decodeNullableObject(
        map['softDeletePolicy'],
        SoftDeletePolicyResponse.fromMap,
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
