// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_watcher_args_doc}
/// Arguments for getNetworkWatcher.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_watcher_args_doc}
class const GetNetworkWatcherArgs({
  /// The name of the network watcher.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkWatcherName': networkWatcherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
