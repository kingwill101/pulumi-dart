// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_credential_vminstance_guest_agent_response.dart';
import 'http_proxy_configuration_response.dart';
import 'resource_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVMInstanceGuestAgent.
class const GetVMInstanceGuestAgentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Username / Password Credentials to provision guest agent.
  final GuestCredentialVMInstanceGuestAgentResponse? credentials,

  /// Gets the name of the corresponding resource in Kubernetes.
  final String? customResourceName,

  /// HTTP Proxy configuration for the VM.
  final HttpProxyConfigurationResponse? httpProxyConfig,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource id of the private link scope this machine is assigned to, if any.
  final String? privateLinkScopeResourceId,

  /// Gets or sets the guest agent provisioning action.
  final String? provisioningAction,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// Gets or sets the guest agent status.
  final String? status,

  /// The resource status information.
  final List<ResourceStatusResponse>? statuses,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets or sets a unique identifier for this resource.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'credentials': ?credentials?.toMap(),
      'customResourceName': ?customResourceName,
      'httpProxyConfig': ?httpProxyConfig?.toMap(),
      'id': ?id,
      'name': ?name,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'provisioningAction': ?provisioningAction,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        GuestCredentialVMInstanceGuestAgentResponse.fromMap,
      ),
      customResourceName: pulumi.decodeOptional(
        map['customResourceName'],
        pulumi.decodeString,
      ),
      httpProxyConfig: pulumi.decodeNullableObject(
        map['httpProxyConfig'],
        HttpProxyConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkScopeResourceId: pulumi.decodeOptional(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      provisioningAction: pulumi.decodeOptional(
        map['provisioningAction'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceStatusResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
