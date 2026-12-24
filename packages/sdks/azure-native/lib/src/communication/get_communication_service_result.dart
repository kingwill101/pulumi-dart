// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCommunicationService.
class const GetCommunicationServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The location where the communication service stores its data at rest.
  final String? dataLocation,

  /// Disable local authentication for the CommunicationService.
  final bool? disableLocalAuth,

  /// FQDN of the CommunicationService instance.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The immutable resource Id of the communication service.
  final String? immutableResourceId,

  /// List of email Domain resource Ids.
  final List<String>? linkedDomains,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Resource ID of an Azure Notification Hub linked to this resource.
  final String? notificationHubId,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Allow, disallow, or let network security perimeter configuration control public network access to the protected resource. Value is optional but if passed in, it must be 'Enabled', 'Disabled' or 'SecuredByPerimeter'.
  final String? publicNetworkAccess,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the CommunicationService resource. Probably you need the same or higher version of client SDKs.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataLocation': ?dataLocation,
      'disableLocalAuth': ?disableLocalAuth,
      'hostName': ?hostName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'immutableResourceId': ?immutableResourceId,
      'linkedDomains': ?linkedDomains,
      'location': ?location,
      'name': ?name,
      'notificationHubId': ?notificationHubId,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataLocation: pulumi.decodeOptional(
        map['dataLocation'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptional(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      immutableResourceId: pulumi.decodeOptional(
        map['immutableResourceId'],
        pulumi.decodeString,
      ),
      linkedDomains: pulumi.decodeOptional(
        map['linkedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationHubId: pulumi.decodeOptional(
        map['notificationHubId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
