// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_credential.dart';
import 'http_proxy_configuration.dart';

/// {@template pulumi_scvmm_guest_agent_args_doc}
/// The set of arguments for GuestAgent.
/// {@endtemplate}
/// {@macro pulumi_scvmm_guest_agent_args_doc}
class const GuestAgentArgs({
  /// Username / Password Credentials to provision guest agent.
  final pulumi.Input<GuestCredential?>? credentials,

  /// Name of the guestAgents.
  final pulumi.Input<String?>? guestAgentName,

  /// HTTP Proxy configuration for the VM.
  final pulumi.Input<HttpProxyConfiguration?>? httpProxyConfig,

  /// Gets or sets the guest agent provisioning action.
  final pulumi.Input<dynamic>? provisioningAction,

  /// The name of the resource group.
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
      'guestAgentName': ?guestAgentName,
      'httpProxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HttpProxyConfiguration,
            Map<String, dynamic>
          >(httpProxyConfig, (value) => value.toMap()),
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
      guestAgentName: pulumi.decodeOptionalInput(
        map['guestAgentName'],
        pulumi.decodeString,
      ),
      httpProxyConfig: pulumi.decodeOptionalObjectInput(
        map['httpProxyConfig'],
        HttpProxyConfiguration.fromMap,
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
