// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_network_network_args_doc}
/// The set of arguments for Network.
/// {@endtemplate}
/// {@macro pulumi_index_network_network_args_doc}
class const NetworkArgs({
  /// Enable or disable delete protection. See "Delete Protection" in the Provider Docs for details.
  final pulumi.Input<bool?>? deleteProtection,

  /// Enable or disable exposing the routes to the vSwitch connection. The exposing only takes effect if a vSwitch connection is active.
  final pulumi.Input<bool?>? exposeRoutesToVswitch,

  /// IP Range of the whole Network which must span all included subnets and route destinations. Must be one of the private ipv4 ranges of RFC1918.
  required final pulumi.Input<String> ipRange,

  /// User-defined labels (key-value pairs) should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Network to create (must be unique per project).
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'exposeRoutesToVswitch': ?exposeRoutesToVswitch,
      'ipRange': ipRange,
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      exposeRoutesToVswitch: pulumi.decodeOptionalInput(
        map['exposeRoutesToVswitch'],
        pulumi.decodeBool,
      ),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
