// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAccessScopeExcludePathDestinationPacketHeaderStatement({
  /// Set of destination addresses.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// Set of destination ports.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Set of destination prefix lists.
  final pulumi.Input<List<String>?>? destinationPrefixLists,

  /// Set of protocols.
  /// Valid values are `tcp` and `udp`.
  final pulumi.Input<List<String>?>? protocols,

  /// Set of source addresses.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// Set of source ports.
  final pulumi.Input<List<String>?>? sourcePorts,

  /// Set of source prefix lists.
  final pulumi.Input<List<String>?>? sourcePrefixLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddresses': ?destinationAddresses,
      'destinationPorts': ?destinationPorts,
      'destinationPrefixLists': ?destinationPrefixLists,
      'protocols': ?protocols,
      'sourceAddresses': ?sourceAddresses,
      'sourcePorts': ?sourcePorts,
      'sourcePrefixLists': ?sourcePrefixLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPrefixLists: pulumi.decodeOptionalInput(
        map['destinationPrefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePrefixLists: pulumi.decodeOptionalInput(
        map['sourcePrefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
