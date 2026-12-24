// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_broker_listener_args_doc}
/// Arguments for getBrokerListener.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_broker_listener_args_doc}
class const GetBrokerListenerArgs({
  /// Name of MQ broker resource
  required final pulumi.Input<String> brokerName,

  /// Name of MQ broker/listener resource
  required final pulumi.Input<String> listenerName,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerName': brokerName,
      'listenerName': listenerName,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      listenerName: pulumi.decodeInput(
        map['listenerName'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
