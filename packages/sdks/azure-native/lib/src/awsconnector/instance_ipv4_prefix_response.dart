// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceIpv4Prefix
class const InstanceIpv4PrefixResponse({
  /// &lt;p&gt;One or more IPv4 prefixes assigned to the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? ipv4Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Prefix': ?ipv4Prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Prefix: pulumi.decodeOptionalInput(
        map['ipv4Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
