// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordsRecord({
  /// The domain name to search for DNS records
  required final pulumi.Input<String> domain,

  /// An unsigned integer between 0-255 used for CAA records.
  required final pulumi.Input<int> flags,

  /// The ID of the record.
  required final pulumi.Input<int> id,

  /// The name of the DNS record.
  required final pulumi.Input<String> name,

  /// The port for SRV records.
  required final pulumi.Input<int> port,

  /// The priority for SRV and MX records.
  required final pulumi.Input<int> priority,

  /// The parameter tag for CAA records.
  required final pulumi.Input<String> tag,

  /// This value is the time to live for the record, in seconds. This defines the time frame that clients can cache queried information before a refresh should be requested.
  required final pulumi.Input<int> ttl,

  /// The type of the DNS record.
  required final pulumi.Input<String> type,

  /// Variable data depending on record type. For example, the "data" value for an A record would be the IPv4 address to which the domain will be mapped. For a CAA record, it would contain the domain name of the CA being granted permission to issue certificates.
  required final pulumi.Input<String> value,

  /// The weight for SRV records.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'flags': flags,
      'id': id,
      'name': name,
      'port': port,
      'priority': priority,
      'tag': tag,
      'ttl': ttl,
      'type': type,
      'value': value,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      flags: pulumi.decodeInput(map['flags'], pulumi.decodeInt),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
