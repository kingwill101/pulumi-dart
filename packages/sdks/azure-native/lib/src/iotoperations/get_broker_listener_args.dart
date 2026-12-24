// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_broker_listener_args_doc}
/// Arguments for getBrokerListener.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_broker_listener_args_doc}
class const GetBrokerListenerArgs({
  /// Name of broker.
  required final pulumi.Input<String> brokerName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// Name of Instance broker listener resource
  required final pulumi.Input<String> listenerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerName': brokerName,
      'instanceName': instanceName,
      'listenerName': listenerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      listenerName: pulumi.decodeInput(
        map['listenerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
