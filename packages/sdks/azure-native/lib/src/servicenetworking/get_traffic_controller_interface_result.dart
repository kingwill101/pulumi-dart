// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';
import 'security_policy_configurations_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTrafficControllerInterface.
class const GetTrafficControllerInterfaceResult({
  /// Associations References List
  final List<ResourceIdResponse>? associations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration Endpoints.
  final List<String>? configurationEndpoints,

  /// Frontends References List
  final List<ResourceIdResponse>? frontends,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Security Policies References List
  final List<ResourceIdResponse>? securityPolicies,

  /// Security Policy Configuration
  final SecurityPolicyConfigurationsResponse? securityPolicyConfigurations,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'configurationEndpoints': ?configurationEndpoints,
      'frontends': ?switch (frontends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'securityPolicies': ?switch (securityPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'securityPolicyConfigurations': ?securityPolicyConfigurations?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationEndpoints: pulumi.decodeOptional(
        map['configurationEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frontends: pulumi.decodeOptional(
        map['frontends'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      securityPolicies: pulumi.decodeOptional(
        map['securityPolicies'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      securityPolicyConfigurations: pulumi.decodeNullableObject(
        map['securityPolicyConfigurations'],
        SecurityPolicyConfigurationsResponse.fromMap,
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
