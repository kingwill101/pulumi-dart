// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_protocol_version.dart';

/// Filter matches L4 traffic.
class const Filter({
  /// Optional. The destination IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0" if protocol version is IPv4.
  final pulumi.Input<String?>? destRange,

  /// Optional. The IP protocol that this policy-based route applies to. Valid values are 'TCP', 'UDP', and 'ALL'. Default is 'ALL'.
  final pulumi.Input<String?>? ipProtocol,

  /// Internet protocol versions this policy-based route applies to. For this version, only IPV4 is supported.
  required final pulumi.Input<FilterProtocolVersion> protocolVersion,

  /// Optional. The source IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0" if protocol version is IPv4.
  final pulumi.Input<String?>? srcRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destRange': ?destRange,
      'ipProtocol': ?ipProtocol,
      'protocolVersion':
          pulumi.Input.mapInputValue<FilterProtocolVersion, String>(
            protocolVersion,
            (value) => value.wireValue,
          ),
      'srcRange': ?srcRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destRange: pulumi.decodeOptionalInput(
        map['destRange'],
        pulumi.decodeString,
      ),
      ipProtocol: pulumi.decodeOptionalInput(
        map['ipProtocol'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeEnumInput(
        map['protocolVersion'],
        FilterProtocolVersion.fromValue,
      ),
      srcRange: pulumi.decodeOptionalInput(
        map['srcRange'],
        pulumi.decodeString,
      ),
    );
  }
}
