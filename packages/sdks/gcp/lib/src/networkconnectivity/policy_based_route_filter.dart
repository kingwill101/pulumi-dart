// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyBasedRouteFilter({
  /// The destination IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0".
  final pulumi.Input<String?>? destRange,

  /// The IP protocol that this policy-based route applies to. Valid values are 'TCP', 'UDP', and 'ALL'. Default is 'ALL'.
  final pulumi.Input<String?>? ipProtocol,

  /// Internet protocol versions this policy-based route applies to.
  /// Possible values are: `IPV4`, `IPV6`.
  required final pulumi.Input<String> protocolVersion,

  /// The source IP range of outgoing packets that this policy-based route applies to. Default is "0.0.0.0/0".
  final pulumi.Input<String?>? srcRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destRange': ?destRange,
      'ipProtocol': ?ipProtocol,
      'protocolVersion': protocolVersion,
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
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      srcRange: pulumi.decodeOptionalInput(
        map['srcRange'],
        pulumi.decodeString,
      ),
    );
  }
}
