// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_registered_prefix_args_doc}
/// The set of arguments for RegisteredPrefix.
/// {@endtemplate}
/// {@macro pulumi_peering_registered_prefix_args_doc}
class const RegisteredPrefixArgs({
  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The customer's prefix from which traffic originates.
  final pulumi.Input<String?>? prefix,

  /// The name of the registered prefix.
  final pulumi.Input<String?>? registeredPrefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringName': peeringName,
      'prefix': ?prefix,
      'registeredPrefixName': ?registeredPrefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      registeredPrefixName: pulumi.decodeOptionalInput(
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
