// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWCFRelay.
class const GetWCFRelayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the WCF relay was created.
  final String? createdAt,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Returns true if the relay is dynamic; otherwise, false.
  final bool? isDynamic,

  /// The number of listeners for this relay. Note that min :1 and max:25 are supported.
  final int? listenerCount,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// WCF relay type.
  final String? relayType,

  /// Returns true if client authorization is needed for this relay; otherwise, false.
  final bool? requiresClientAuthorization,

  /// Returns true if transport security is needed for this relay; otherwise, false.
  final bool? requiresTransportSecurity,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The time the namespace was updated.
  final String? updatedAt,

  /// The usermetadata is a placeholder to store user-defined string data for the WCF Relay endpoint. For example, it can be used to store descriptive data, such as list of teams and their contact information. Also, user-defined configuration settings can be stored.
  final String? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'id': ?id,
      'isDynamic': ?isDynamic,
      'listenerCount': ?listenerCount,
      'location': ?location,
      'name': ?name,
      'relayType': ?relayType,
      'requiresClientAuthorization': ?requiresClientAuthorization,
      'requiresTransportSecurity': ?requiresTransportSecurity,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedAt': ?updatedAt,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDynamic: pulumi.decodeOptional(map['isDynamic'], pulumi.decodeBool),
      listenerCount: pulumi.decodeOptional(
        map['listenerCount'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      relayType: pulumi.decodeOptional(map['relayType'], pulumi.decodeString),
      requiresClientAuthorization: pulumi.decodeOptional(
        map['requiresClientAuthorization'],
        pulumi.decodeBool,
      ),
      requiresTransportSecurity: pulumi.decodeOptional(
        map['requiresTransportSecurity'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userMetadata: pulumi.decodeOptional(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
