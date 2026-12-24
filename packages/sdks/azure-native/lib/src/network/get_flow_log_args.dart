// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_flow_log_args_doc}
/// Arguments for getFlowLog.
/// {@endtemplate}
/// {@macro pulumi_network_get_flow_log_args_doc}
class const GetFlowLogArgs({
  /// The name of the flow log resource.
  required final pulumi.Input<String> flowLogName,

  /// The name of the network watcher.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowLogName': flowLogName,
      'networkWatcherName': networkWatcherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowLogName: pulumi.decodeInput(map['flowLogName'], pulumi.decodeString),
      networkWatcherName: pulumi.decodeInput(
        map['networkWatcherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
