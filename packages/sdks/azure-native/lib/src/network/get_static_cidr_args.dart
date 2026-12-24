// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_static_cidr_args_doc}
/// Arguments for getStaticCidr.
/// {@endtemplate}
/// {@macro pulumi_network_get_static_cidr_args_doc}
class const GetStaticCidrArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Pool resource name.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// StaticCidr resource name to retrieve.
  required final pulumi.Input<String> staticCidrName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'staticCidrName': staticCidrName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticCidrName: pulumi.decodeInput(
        map['staticCidrName'],
        pulumi.decodeString,
      ),
    );
  }
}
