// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_watcher_get_network_watcher_args_doc}
/// Arguments for getNetworkWatcher.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_watcher_get_network_watcher_args_doc}
class const GetNetworkWatcherArgs({
  /// Specifies the Name of the Network Watcher.
  required final pulumi.Input<String> name,

  /// Specifies the Name of the Resource Group within which the Network Watcher exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
