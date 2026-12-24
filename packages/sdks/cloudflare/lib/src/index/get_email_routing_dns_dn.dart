// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailRoutingDnsDn({
  /// DNS record content.
  required final pulumi.Input<String> content,

  /// DNS record name (or @ for the zone apex).
  required final pulumi.Input<String> name,

  /// Required for MX, SRV and URI records. Unused by other record types. Records with lower priorities are preferred.
  required final pulumi.Input<double> priority,

  /// Time to live, in seconds, of the DNS record. Must be between 60 and 86400, or 1 for 'automatic'.
  required final pulumi.Input<double> ttl,

  /// DNS record type.
  /// Available values: "A", "AAAA", "CNAME", "HTTPS", "TXT", "SRV", "LOC", "MX", "NS", "CERT", "DNSKEY", "DS", "NAPTR", "SMIMEA", "SSHFP", "SVCB", "TLSA", "URI".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'name': name,
      'priority': priority,
      'ttl': ttl,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
