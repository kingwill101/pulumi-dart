// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_list_effective_virtual_network_by_network_group_args_doc}
/// Arguments for listListEffectiveVirtualNetworkByNetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_network_list_list_effective_virtual_network_by_network_group_args_doc}
class const ListListEffectiveVirtualNetworkByNetworkGroupArgs({
  /// The name of the network group.
  required final pulumi.Input<String> networkGroupName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final pulumi.Input<String?>? skipToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkGroupName': networkGroupName,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkGroupName: pulumi.decodeInput(
        map['networkGroupName'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
    );
  }
}
