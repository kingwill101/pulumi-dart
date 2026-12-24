// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Header
class const HeaderResponse({
  /// Property destination
  final pulumi.Input<String?>? destination,

  /// Property destinationPort
  final pulumi.Input<String?>? destinationPort,

  /// Property direction
  final pulumi.Input<String?>? direction,

  /// Property protocol
  final pulumi.Input<String?>? protocol,

  /// Property source
  final pulumi.Input<String?>? source,

  /// Property sourcePort
  final pulumi.Input<String?>? sourcePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'destinationPort': ?destinationPort,
      'direction': ?direction,
      'protocol': ?protocol,
      'source': ?source,
      'sourcePort': ?sourcePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourcePort: pulumi.decodeOptionalInput(
        map['sourcePort'],
        pulumi.decodeString,
      ),
    );
  }
}
