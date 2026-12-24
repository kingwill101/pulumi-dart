// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_prefix_args_doc}
/// Arguments for getPrefix.
/// {@endtemplate}
/// {@macro pulumi_peering_get_prefix_args_doc}
class const GetPrefixArgs({
  /// The properties to be expanded.
  final pulumi.Input<String?>? expand,

  /// The name of the peering service.
  required final pulumi.Input<String> peeringServiceName,

  /// The name of the prefix.
  required final pulumi.Input<String> prefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'peeringServiceName': peeringServiceName,
      'prefixName': prefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      peeringServiceName: pulumi.decodeInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      prefixName: pulumi.decodeInput(map['prefixName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
