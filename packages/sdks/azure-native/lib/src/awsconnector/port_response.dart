// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Port
class const PortResponse({
  /// Access Direction for Protocol of the Instance(inbound/outbound).
  final pulumi.Input<String?>? accessDirection,

  /// Access From Protocol of the Instance.
  final pulumi.Input<String?>? accessFrom,

  /// Access Type Protocol of the Instance.
  final pulumi.Input<String?>? accessType,

  /// cidr List Aliases
  final pulumi.Input<List<String>?>? cidrListAliases,

  /// Property cidrs
  final pulumi.Input<List<String>?>? cidrs,

  /// CommonName for Protocol of the Instance.
  final pulumi.Input<String?>? commonName,

  /// From Port of the Instance.
  final pulumi.Input<int?>? fromPort,

  /// IPv6 Cidrs
  final pulumi.Input<List<String>?>? ipv6Cidrs,

  /// Port Protocol of the Instance.
  final pulumi.Input<String?>? protocol,

  /// To Port of the Instance.
  final pulumi.Input<int?>? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessDirection': ?accessDirection,
      'accessFrom': ?accessFrom,
      'accessType': ?accessType,
      'cidrListAliases': ?cidrListAliases,
      'cidrs': ?cidrs,
      'commonName': ?commonName,
      'fromPort': ?fromPort,
      'ipv6Cidrs': ?ipv6Cidrs,
      'protocol': ?protocol,
      'toPort': ?toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessDirection: pulumi.decodeOptionalInput(
        map['accessDirection'],
        pulumi.decodeString,
      ),
      accessFrom: pulumi.decodeOptionalInput(
        map['accessFrom'],
        pulumi.decodeString,
      ),
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      cidrListAliases: pulumi.decodeOptionalInput(
        map['cidrListAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      fromPort: pulumi.decodeOptionalInput(map['fromPort'], pulumi.decodeInt),
      ipv6Cidrs: pulumi.decodeOptionalInput(
        map['ipv6Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
