// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceIpv6Prefix
class const InstanceIpv6PrefixResponse({
  /// &lt;p&gt;One or more IPv6 prefixes assigned to the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? ipv6Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv6Prefix': ?ipv6Prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6Prefix: pulumi.decodeOptionalInput(
        map['ipv6Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
