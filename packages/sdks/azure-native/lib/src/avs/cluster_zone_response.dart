// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Zone and associated hosts info
class const ClusterZoneResponse({
  /// List of hosts belonging to the availability zone in a cluster
  required final pulumi.Input<List<String>> hosts,

  /// Availability zone identifier
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hosts': hosts, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
