// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_prefix_args_doc}
/// The set of arguments for Prefix.
/// {@endtemplate}
/// {@macro pulumi_peering_prefix_args_doc}
class const PrefixArgs({
  /// The name of the peering service.
  required final pulumi.Input<String> peeringServiceName,

  /// The peering service prefix key
  final pulumi.Input<String?>? peeringServicePrefixKey,

  /// The prefix from which your traffic originates.
  final pulumi.Input<String?>? prefix,

  /// The name of the prefix.
  final pulumi.Input<String?>? prefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringServiceName': peeringServiceName,
      'peeringServicePrefixKey': ?peeringServicePrefixKey,
      'prefix': ?prefix,
      'prefixName': ?prefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringServiceName: pulumi.decodeInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      peeringServicePrefixKey: pulumi.decodeOptionalInput(
        map['peeringServicePrefixKey'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      prefixName: pulumi.decodeOptionalInput(
        map['prefixName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
