// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_credential.dart';

/// {@template pulumi_azurestackhci_guest_agent_args_doc}
/// The set of arguments for GuestAgent.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_guest_agent_args_doc}
class const GuestAgentArgs({
  /// Username / Password Credentials to provision guest agent.
  final pulumi.Input<GuestCredential?>? credentials,

  /// The guest agent provisioning action.
  final pulumi.Input<dynamic>? provisioningAction,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            GuestCredential,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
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
      provisioningAction: pulumi.decodeOptionalInput(
        map['provisioningAction'],
        (value) => value,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
