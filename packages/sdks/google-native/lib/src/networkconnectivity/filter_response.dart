// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter matches L4 traffic.
class const FilterResponse({
  /// Optional. The destination IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0" if protocol version is IPv4.
  required final pulumi.Input<String> destRange,

  /// Optional. The IP protocol that this policy-based route applies to. Valid values are 'TCP', 'UDP', and 'ALL'. Default is 'ALL'.
  required final pulumi.Input<String> ipProtocol,

  /// Internet protocol versions this policy-based route applies to. For this version, only IPV4 is supported.
  required final pulumi.Input<String> protocolVersion,

  /// Optional. The source IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0" if protocol version is IPv4.
  required final pulumi.Input<String> srcRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destRange': destRange,
      'ipProtocol': ipProtocol,
      'protocolVersion': protocolVersion,
      'srcRange': srcRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destRange: pulumi.decodeInput(map['destRange'], pulumi.decodeString),
      ipProtocol: pulumi.decodeInput(map['ipProtocol'], pulumi.decodeString),
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      srcRange: pulumi.decodeInput(map['srcRange'], pulumi.decodeString),
    );
  }
}
