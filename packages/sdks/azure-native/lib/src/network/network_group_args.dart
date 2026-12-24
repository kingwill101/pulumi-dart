// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_group_args_doc}
/// The set of arguments for NetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_network_network_group_args_doc}
class const NetworkGroupArgs({
  /// A description of the network group.
  final pulumi.Input<String?>? description,

  /// The type of the group member.
  final pulumi.Input<dynamic>? memberType,

  /// The name of the network group.
  final pulumi.Input<String?>? networkGroupName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'memberType': ?memberType,
      'networkGroupName': ?networkGroupName,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      memberType: pulumi.decodeOptionalInput(
        map['memberType'],
        (value) => value,
      ),
      networkGroupName: pulumi.decodeOptionalInput(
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
    );
  }
}
