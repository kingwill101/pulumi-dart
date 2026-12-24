// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_access_bridge_args_doc}
/// Arguments for getAccessBridge.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_access_bridge_args_doc}
class const GetAccessBridgeArgs({
  /// The name of the access bridge.
  required final pulumi.Input<String> accessBridgeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessBridgeName': accessBridgeName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessBridgeName: pulumi.decodeInput(
        map['accessBridgeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
