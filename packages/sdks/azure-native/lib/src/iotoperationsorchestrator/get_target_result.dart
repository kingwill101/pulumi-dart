// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_properties_response.dart';
import 'extended_location_response.dart';
import 'reconciliation_policy_response.dart';
import 'system_data_response.dart';
import 'topologies_properties_response.dart';

/// Result data returned by getTarget.
class const GetTargetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A list of components.
  final List<ComponentPropertiesResponse>? components,

  /// Edge location of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Reconciliation Policy.
  final ReconciliationPolicyResponse? reconciliationPolicy,

  /// Deployment scope (such as Kubernetes namespace).
  final String? scope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Defines the device topology for a target or instance.
  final List<TopologiesPropertiesResponse>? topologies,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the particular resource.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'components': ?switch (components) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ComponentPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'reconciliationPolicy': ?reconciliationPolicy?.toMap(),
      'scope': ?scope,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'topologies': ?switch (topologies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TopologiesPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      components: pulumi.decodeOptional(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, ComponentPropertiesResponse.fromMap),
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reconciliationPolicy: pulumi.decodeNullableObject(
        map['reconciliationPolicy'],
        ReconciliationPolicyResponse.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topologies: pulumi.decodeOptional(
        map['topologies'],
        (value) => pulumi.decodeObjectList(
          value,
          TopologiesPropertiesResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
