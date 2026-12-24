// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'reconciliation_policy_response.dart';
import 'system_data_response.dart';
import 'target_selector_properties_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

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

  /// Name of the solution.
  final String? solution,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Defines the Target the Instance will deploy to.
  final TargetSelectorPropertiesResponse? target,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the particular resource.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'reconciliationPolicy': ?reconciliationPolicy?.toMap(),
      'scope': ?scope,
      'solution': ?solution,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'target': ?target?.toMap(),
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
      solution: pulumi.decodeOptional(map['solution'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeNullableObject(
        map['target'],
        TargetSelectorPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
