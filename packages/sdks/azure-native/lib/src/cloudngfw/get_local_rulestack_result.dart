// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_properties_response.dart';
import 'security_services_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLocalRulestack.
class const GetLocalRulestackResult({
  /// subscription scope of global rulestack
  final List<String>? associatedSubscriptions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Mode for default rules creation
  final String? defaultMode,

  /// rulestack description
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedIdentityPropertiesResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// minimum version
  final String? minAppIdVersion,

  /// The name of the resource
  final String? name,

  /// PanEtag info
  final String? panEtag,

  /// Rulestack Location, Required for GlobalRulestacks, Not for LocalRulestacks
  final String? panLocation,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Rulestack Type
  final String? scope,

  /// Security Profile
  final SecurityServicesResponse? securityServices,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedSubscriptions': ?associatedSubscriptions,
      'azureApiVersion': ?azureApiVersion,
      'defaultMode': ?defaultMode,
      'description': ?description,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'minAppIdVersion': ?minAppIdVersion,
      'name': ?name,
      'panEtag': ?panEtag,
      'panLocation': ?panLocation,
      'provisioningState': ?provisioningState,
      'scope': ?scope,
      'securityServices': ?securityServices?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedSubscriptions: pulumi.decodeOptional(
        map['associatedSubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultMode: pulumi.decodeOptional(
        map['defaultMode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedIdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minAppIdVersion: pulumi.decodeOptional(
        map['minAppIdVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      panEtag: pulumi.decodeOptional(map['panEtag'], pulumi.decodeString),
      panLocation: pulumi.decodeOptional(
        map['panLocation'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      securityServices: pulumi.decodeNullableObject(
        map['securityServices'],
        SecurityServicesResponse.fromMap,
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
