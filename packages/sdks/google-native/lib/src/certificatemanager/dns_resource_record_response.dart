// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The structure describing the DNS Resource Record that needs to be added to DNS configuration for the authorization to be usable by certificate.
class const DnsResourceRecordResponse({
  /// Data of the DNS Resource Record.
  required final pulumi.Input<String> data,

  /// Fully qualified name of the DNS Resource Record. e.g. `_acme-challenge.example.com`
  required final pulumi.Input<String> name,

  /// Type of the DNS Resource Record. Currently always set to "CNAME".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data, 'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
