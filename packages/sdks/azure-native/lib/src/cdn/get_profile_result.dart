// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'profile_log_scrubbing_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProfile.
class const GetProfileResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Key-Value pair representing additional properties for profiles.
  final Map<String, String>? extendedProperties,

  /// The Id of the frontdoor.
  final String? frontDoorId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// Kind of the profile. Used by portal to differentiate traditional CDN profile and new AFD profile.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// Defines rules that scrub sensitive fields in the Azure Front Door profile logs.
  final ProfileLogScrubbingResponse? logScrubbing,

  /// The name of the resource
  final String? name,

  /// Send and receive timeout on forwarding request to the origin. When timeout is reached, the request fails and returns.
  final int? originResponseTimeoutSeconds,

  /// Provisioning status of the profile.
  final String? provisioningState,

  /// Resource status of the profile.
  final String? resourceState,

  /// The pricing tier (defines Azure Front Door Standard or Premium or a CDN provider, feature list and rate) of the profile.
  final SkuResponse? sku,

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
      'extendedProperties': ?extendedProperties,
      'frontDoorId': ?frontDoorId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'logScrubbing': ?logScrubbing?.toMap(),
      'name': ?name,
      'originResponseTimeoutSeconds': ?originResponseTimeoutSeconds,
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'sku': ?sku?.toMap(),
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
      extendedProperties: pulumi.decodeOptional(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      frontDoorId: pulumi.decodeOptional(
        map['frontDoorId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logScrubbing: pulumi.decodeNullableObject(
        map['logScrubbing'],
        ProfileLogScrubbingResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      originResponseTimeoutSeconds: pulumi.decodeOptional(
        map['originResponseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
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
