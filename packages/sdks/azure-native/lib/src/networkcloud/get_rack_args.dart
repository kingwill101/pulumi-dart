// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_rack_args_doc}
/// Arguments for getRack.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_rack_args_doc}
class const GetRackArgs({
  /// The name of the rack.
  required final pulumi.Input<String> rackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rackName': rackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rackName: pulumi.decodeInput(map['rackName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
