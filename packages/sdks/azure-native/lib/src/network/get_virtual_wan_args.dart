// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_wan_args_doc}
/// Arguments for getVirtualWan.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_wan_args_doc}
class const GetVirtualWanArgs({
  /// The resource group name of the VirtualWan.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualWAN being retrieved.
  required final pulumi.Input<String> virtualWANName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualWANName': virtualWANName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualWANName: pulumi.decodeInput(
        map['virtualWANName'],
        pulumi.decodeString,
      ),
    );
  }
}
