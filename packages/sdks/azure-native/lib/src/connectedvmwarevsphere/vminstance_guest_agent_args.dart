// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_credential.dart';
import 'http_proxy_configuration.dart';

/// {@template pulumi_connectedvmwarevsphere_vminstance_guest_agent_args_doc}
/// The set of arguments for VMInstanceGuestAgent.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_vminstance_guest_agent_args_doc}
class const VMInstanceGuestAgentArgs({
  /// Username / Password Credentials to provision guest agent.
  final pulumi.Input<GuestCredential?>? credentials,

  /// HTTP Proxy configuration for the VM.
  final pulumi.Input<HttpProxyConfiguration?>? httpProxyConfig,

  /// The resource id of the private link scope this machine is assigned to, if any.
  final pulumi.Input<String?>? privateLinkScopeResourceId,

  /// Gets or sets the guest agent provisioning action.
  final pulumi.Input<dynamic>? provisioningAction,

  /// The fully qualified Azure Resource manager identifier of the Hybrid Compute machine resource to be extended.
  required final pulumi.Input<String> resourceUri,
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
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'provisioningAction': ?provisioningAction,
      'resourceUri': resourceUri,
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
      privateLinkScopeResourceId: pulumi.decodeOptionalInput(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      provisioningAction: pulumi.decodeOptionalInput(
        map['provisioningAction'],
        (value) => value,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
