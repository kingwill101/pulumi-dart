// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_policy_identity_response.dart';
import 'properties_encryption_response.dart';
import 'properties_lockbox_response.dart';
import 'properties_network_injection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEnterprisePolicy.
class const GetEnterprisePolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The encryption settings for a configuration store.
  final PropertiesEncryptionResponse? encryption,

  /// The health status of the resource.
  final String? healthStatus,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the EnterprisePolicy.
  final EnterprisePolicyIdentityResponse? identity,

  /// The kind (type) of Enterprise Policy.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// Settings concerning lockbox.
  final PropertiesLockboxResponse? lockbox,

  /// The name of the resource
  final String? name,

  /// Settings concerning network injection.
  final PropertiesNetworkInjectionResponse? networkInjection,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The internally assigned unique identifier of the resource.
  final String? systemId,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'encryption': ?encryption?.toMap(),
      'healthStatus': ?healthStatus,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'lockbox': ?lockbox?.toMap(),
      'name': ?name,
      'networkInjection': ?networkInjection?.toMap(),
      'systemData': ?systemData?.toMap(),
      'systemId': ?systemId,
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
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        PropertiesEncryptionResponse.fromMap,
      ),
      healthStatus: pulumi.decodeOptional(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        EnterprisePolicyIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      lockbox: pulumi.decodeNullableObject(
        map['lockbox'],
        PropertiesLockboxResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInjection: pulumi.decodeNullableObject(
        map['networkInjection'],
        PropertiesNetworkInjectionResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      systemId: pulumi.decodeOptional(map['systemId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
