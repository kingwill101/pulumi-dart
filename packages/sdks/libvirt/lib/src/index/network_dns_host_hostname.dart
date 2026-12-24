// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkDnsHostHostname({
  /// Sets the value of each hostname in the DNS configuration, allowing for individual identification.
  required final pulumi.Input<String> hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': hostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
    );
  }
}
