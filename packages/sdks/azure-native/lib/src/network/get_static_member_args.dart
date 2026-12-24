// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_static_member_args_doc}
/// Arguments for getStaticMember.
/// {@endtemplate}
/// {@macro pulumi_network_get_static_member_args_doc}
class const GetStaticMemberArgs({
  /// The name of the network group.
  required final pulumi.Input<String> networkGroupName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the static member.
  required final pulumi.Input<String> staticMemberName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkGroupName': networkGroupName,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'staticMemberName': staticMemberName,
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
      staticMemberName: pulumi.decodeInput(
        map['staticMemberName'],
        pulumi.decodeString,
      ),
    );
  }
}
