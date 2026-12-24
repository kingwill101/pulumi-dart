// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_registered_prefix_args_doc}
/// Arguments for getRegisteredPrefix.
/// {@endtemplate}
/// {@macro pulumi_peering_get_registered_prefix_args_doc}
class const GetRegisteredPrefixArgs({
  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the registered prefix.
  required final pulumi.Input<String> registeredPrefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringName': peeringName,
      'registeredPrefixName': registeredPrefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      registeredPrefixName: pulumi.decodeInput(
        map['registeredPrefixName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
