// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_effective_virtual_network_by_network_manager_args_doc}
/// Arguments for listEffectiveVirtualNetworkByNetworkManager.
/// {@endtemplate}
/// {@macro pulumi_network_list_effective_virtual_network_by_network_manager_args_doc}
class const ListEffectiveVirtualNetworkByNetworkManagerArgs({
  /// Conditional Members.
  final pulumi.Input<String?>? conditionalMembers,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Continuation token for pagination, capturing the next page size and offset, as well as the context of the query.
  final pulumi.Input<String?>? skipToken,

  /// An optional query parameter which specifies the maximum number of records to be returned by the server.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalMembers': ?conditionalMembers,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalMembers: pulumi.decodeOptionalInput(
        map['conditionalMembers'],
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
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
