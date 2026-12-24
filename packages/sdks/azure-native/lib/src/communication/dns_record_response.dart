// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class that represents a VerificationStatus record.
class const DnsRecordResponse({
  /// Name of the DNS record.
  required final pulumi.Input<String> name,

  /// Represents an expiry time in seconds to represent how long this entry can be cached by the resolver, default = 3600sec.
  required final pulumi.Input<int> ttl,

  /// Type of the DNS record. Example: TXT
  required final pulumi.Input<String> type,

  /// Value of the DNS record.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'ttl': ttl,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
