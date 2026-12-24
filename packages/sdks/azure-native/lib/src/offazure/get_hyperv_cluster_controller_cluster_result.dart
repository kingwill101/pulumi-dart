// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getHypervClusterControllerCluster.
class const GetHypervClusterControllerClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the timestamp marking Hyper-V cluster creation.
  final String? createdTimestamp,

  /// Gets the errors.
  final List<HealthErrorDetailsResponse>? errors,

  /// Gets or sets the FQDN/IPAddress of the Hyper-V cluster.
  final String? fqdn,

  /// Gets the functional level of the Hyper-V cluster.
  final int? functionalLevel,

  /// Gets or sets list of hosts (FQDN) currently being tracked by the cluster.
  final List<String>? hostFqdnList,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Gets or sets Run as account ID of the Hyper-V cluster.
  final String? runAsAccountId,

  /// Gets the status of the Hyper-V cluster.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets the timestamp marking last updated on the Hyper-V cluster.
  final String? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTimestamp': ?createdTimestamp,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HealthErrorDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fqdn': ?fqdn,
      'functionalLevel': ?functionalLevel,
      'hostFqdnList': ?hostFqdnList,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'runAsAccountId': ?runAsAccountId,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorDetailsResponse.fromMap),
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      functionalLevel: pulumi.decodeOptional(
        map['functionalLevel'],
        pulumi.decodeInt,
      ),
      hostFqdnList: pulumi.decodeOptional(
        map['hostFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptional(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
