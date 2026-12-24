// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_broker_authorization_args_doc}
/// Arguments for getBrokerAuthorization.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_broker_authorization_args_doc}
class const GetBrokerAuthorizationArgs({
  /// Name of MQ broker/authorization resource
  required final pulumi.Input<String> authorizationName,

  /// Name of MQ broker resource
  required final pulumi.Input<String> brokerName,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationName': authorizationName,
      'brokerName': brokerName,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationName: pulumi.decodeInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
