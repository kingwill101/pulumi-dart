// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_policy_virtual_machine_response.dart';
import 'jit_network_access_request_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJitNetworkAccessPolicy.
class const GetJitNetworkAccessPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of the resource
  final String? kind,

  /// Location where the resource is stored
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets the provisioning state of the Just-in-Time policy.
  final String? provisioningState,
  final List<JitNetworkAccessRequestResponse>? requests,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Configurations for Microsoft.Compute/virtualMachines resource type.
  final List<JitNetworkAccessPolicyVirtualMachineResponse>? virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'requests': ?switch (requests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            JitNetworkAccessRequestResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'virtualMachines': ?switch (virtualMachines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            JitNetworkAccessPolicyVirtualMachineResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requests: pulumi.decodeOptional(
        map['requests'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessRequestResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachines: pulumi.decodeOptional(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessPolicyVirtualMachineResponse.fromMap,
        ),
      ),
    );
  }
}
