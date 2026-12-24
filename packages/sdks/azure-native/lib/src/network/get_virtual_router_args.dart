// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_router_args_doc}
/// Arguments for getVirtualRouter.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_router_args_doc}
class const GetVirtualRouterArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Router.
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'virtualRouterName': virtualRouterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualRouterName: pulumi.decodeInput(
        map['virtualRouterName'],
        pulumi.decodeString,
      ),
    );
  }
}
