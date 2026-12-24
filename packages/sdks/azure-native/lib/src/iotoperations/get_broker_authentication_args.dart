// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_broker_authentication_args_doc}
/// Arguments for getBrokerAuthentication.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_broker_authentication_args_doc}
class const GetBrokerAuthenticationArgs({
  /// Name of Instance broker authentication resource
  required final pulumi.Input<String> authenticationName,

  /// Name of broker.
  required final pulumi.Input<String> brokerName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationName': authenticationName,
      'brokerName': brokerName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationName: pulumi.decodeInput(
        map['authenticationName'],
        pulumi.decodeString,
      ),
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
