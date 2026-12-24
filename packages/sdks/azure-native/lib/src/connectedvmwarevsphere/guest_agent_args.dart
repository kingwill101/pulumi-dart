// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_credential.dart';
import 'http_proxy_configuration.dart';

/// {@template pulumi_connectedvmwarevsphere_guest_agent_args_doc}
/// The set of arguments for GuestAgent.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_guest_agent_args_doc}
class const GuestAgentArgs({
  /// Username / Password Credentials to provision guest agent.
  final pulumi.Input<GuestCredential?>? credentials,

  /// HTTP Proxy configuration for the VM.
  final pulumi.Input<HttpProxyConfiguration?>? httpProxyConfig,

  /// Name of the guestAgents.
  final pulumi.Input<String?>? name,

  /// The resource id of the private link scope this machine is assigned to, if any.
  final pulumi.Input<String?>? privateLinkScopeResourceId,

  /// Gets or sets the guest agent provisioning action.
  final pulumi.Input<dynamic>? provisioningAction,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the vm.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            GuestCredential,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'httpProxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HttpProxyConfiguration,
            Map<String, dynamic>
          >(httpProxyConfig, (value) => value.toMap()),
      'name': ?name,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'provisioningAction': ?provisioningAction,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        GuestCredential.fromMap,
      ),
      httpProxyConfig: pulumi.decodeOptionalObjectInput(
        map['httpProxyConfig'],
        HttpProxyConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkScopeResourceId: pulumi.decodeOptionalInput(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      provisioningAction: pulumi.decodeOptionalInput(
        map['provisioningAction'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
