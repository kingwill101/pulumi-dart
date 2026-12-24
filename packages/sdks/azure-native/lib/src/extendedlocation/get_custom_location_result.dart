// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_location_properties_authentication_response.dart';
import 'identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCustomLocation.
class const GetCustomLocationResult({
  /// This is optional input that contains the authentication that should be used to generate the namespace.
  final CustomLocationPropertiesAuthenticationResponse? authentication,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Contains the reference to the add-on that contains charts to deploy CRDs and operators.
  final List<String>? clusterExtensionIds,

  /// Display name for the Custom Locations location.
  final String? displayName,

  /// Connected Cluster or AKS Cluster. The Custom Locations RP will perform a checkAccess API for listAdminCredentials permissions.
  final String? hostResourceId,

  /// Type of host the Custom Locations is referencing (Kubernetes, etc...).
  final String? hostType,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Identity for the resource.
  final IdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Kubernetes namespace that will be created on the specified cluster.
  final String? namespace,

  /// Provisioning State for the Custom Location.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'clusterExtensionIds': ?clusterExtensionIds,
      'displayName': ?displayName,
      'hostResourceId': ?hostResourceId,
      'hostType': ?hostType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'namespace': ?namespace,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeNullableObject(
        map['authentication'],
        CustomLocationPropertiesAuthenticationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterExtensionIds: pulumi.decodeOptional(
        map['clusterExtensionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostResourceId: pulumi.decodeOptional(
        map['hostResourceId'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeOptional(map['hostType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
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
    );
  }
}
