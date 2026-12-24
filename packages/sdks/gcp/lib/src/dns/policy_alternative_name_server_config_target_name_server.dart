// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyAlternativeNameServerConfigTargetNameServer({
  /// Forwarding path for this TargetNameServer. If unset or `default` Cloud DNS will make forwarding
  /// decision based on address ranges, i.e. RFC1918 addresses go to the VPC, Non-RFC1918 addresses go
  /// to the Internet. When set to `private`, Cloud DNS will always send queries through VPC for this target
  /// Possible values are: `default`, `private`.
  final pulumi.Input<String?>? forwardingPath,

  /// IPv4 address to forward to.
  required final pulumi.Input<String> ipv4Address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardingPath': ?forwardingPath,
      'ipv4Address': ipv4Address,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingPath: pulumi.decodeOptionalInput(
        map['forwardingPath'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
    );
  }
}
