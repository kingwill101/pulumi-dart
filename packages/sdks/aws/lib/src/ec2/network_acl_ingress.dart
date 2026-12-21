// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class NetworkAclIngress {
  /// Action to take.
  final pulumi.Input<String> action;
  /// CIDR block to match. This must be a valid network mask.
  final pulumi.Input<String?>? cidrBlock;
  /// From port to match.
  final pulumi.Input<int> fromPort;
  /// ICMP type code to be used. Default 0.
  final pulumi.Input<int?>? icmpCode;
  /// ICMP type to be used. Default 0.
  final pulumi.Input<int?>? icmpType;
  /// IPv6 CIDR block.
  final pulumi.Input<String?>? ipv6CidrBlock;
  /// Protocol to match. If using the -1 'all' protocol, you must specify a from and to port of 0.
  final pulumi.Input<String> protocol;
  /// Rule number. Used for ordering.
  final pulumi.Input<int> ruleNo;
  /// To port to match.
  ///
  /// &gt; Note: For more information on ICMP types and codes, see here: https://www.iana.org/assignments/icmp-parameters/icmp-parameters.xhtml
  final pulumi.Input<int> toPort;

  /// Creates a new [NetworkAclIngress].
  /// [action] Action to take.
  /// [cidrBlock] CIDR block to match. This must be a valid network mask.
  /// [fromPort] From port to match.
  /// [icmpCode] ICMP type code to be used. Default 0.
  /// [icmpType] ICMP type to be used. Default 0.
  /// [ipv6CidrBlock] IPv6 CIDR block.
  /// [protocol] Protocol to match. If using the -1 'all' protocol, you must specify a from and to port of 0.
  /// [ruleNo] Rule number. Used for ordering.
  /// [toPort] To port to match.
  const NetworkAclIngress({
    required this.action,
    this.cidrBlock,
    required this.fromPort,
    this.icmpCode,
    this.icmpType,
    this.ipv6CidrBlock,
    required this.protocol,
    required this.ruleNo,
    required this.toPort,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'cidrBlock': ?cidrBlock,
      'fromPort': fromPort,
      'icmpCode': ?icmpCode,
      'icmpType': ?icmpType,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'protocol': protocol,
      'ruleNo': ruleNo,
      'toPort': toPort,
    };
  }

  factory NetworkAclIngress.fromMap(Map<String, dynamic> map) {
    return NetworkAclIngress(
      action: pulumi.Input.fromValue(map['action'] as String),
      cidrBlock: (() { final guardedValue = map['cidrBlock']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      fromPort: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['fromPort'])),
      icmpCode: (() { final guardedValue = map['icmpCode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      icmpType: (() { final guardedValue = map['icmpType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      ipv6CidrBlock: (() { final guardedValue = map['ipv6CidrBlock']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      protocol: pulumi.Input.fromValue(map['protocol'] as String),
      ruleNo: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['ruleNo'])),
      toPort: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['toPort'])),
    );
  }
}
