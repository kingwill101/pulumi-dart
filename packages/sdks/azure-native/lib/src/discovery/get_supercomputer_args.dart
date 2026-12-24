// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discovery_get_supercomputer_args_doc}
/// Arguments for getSupercomputer.
/// {@endtemplate}
/// {@macro pulumi_discovery_get_supercomputer_args_doc}
class const GetSupercomputerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Supercomputer
  required final pulumi.Input<String> supercomputerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'supercomputerName': supercomputerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supercomputerName: pulumi.decodeInput(
        map['supercomputerName'],
        pulumi.decodeString,
      ),
    );
  }
}
