// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfacePortForwardRange({
  /// Specifies the ending port number in the forwarded range.
  final pulumi.Input<double?>? end,

  /// Identifies any excluded ports from the forwarding range.
  final pulumi.Input<String?>? exclude,

  /// Sets the starting port number for the forwarding range.
  required final pulumi.Input<double> start,

  /// Specifies the target port to which traffic is forwarded.
  final pulumi.Input<double?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'exclude': ?exclude,
      'start': start,
      'to': ?to,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeNumber),
      exclude: pulumi.decodeOptionalInput(map['exclude'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeNumber),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeNumber),
    );
  }
}
