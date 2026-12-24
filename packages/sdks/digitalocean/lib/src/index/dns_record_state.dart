// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DnsRecord resources.
class const DnsRecordState({
  /// The domain to add the record to.
  final pulumi.Input<String?>? domain,

  /// The flags of the record. Only valid when type is `CAA`. Must be between 0 and 255.
  final pulumi.Input<int?>? flags,

  /// The FQDN of the record
  final pulumi.Input<String?>? fqdn,

  /// The hostname of the record. Use `@` for records on domain's name itself.
  final pulumi.Input<String?>? name,

  /// The port of the record. Only valid when type is `SRV`.  Must be between 1 and 65535.
  final pulumi.Input<int?>? port,

  /// The priority of the record. Only valid when type is `MX` or `SRV`. Must be between 0 and 65535.
  final pulumi.Input<int?>? priority,

  /// The tag of the record. Only valid when type is `CAA`. Must be one of `issue`, `issuewild`, or `iodef`.
  final pulumi.Input<String?>? tag,

  /// The time to live for the record, in seconds. Must be at least 0. Defaults to 1800.
  final pulumi.Input<int?>? ttl,

  /// The type of record. Must be one of `A`, `AAAA`, `CAA`, `CNAME`, `MX`, `NS`, `TXT`, or `SRV`.
  final pulumi.Input<dynamic>? type,

  /// The value of the record.
  final pulumi.Input<String?>? value,

  /// The weight of the record. Only valid when type is `SRV`.  Must be between 0 and 65535.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'flags': ?flags,
      'fqdn': ?fqdn,
      'name': ?name,
      'port': ?port,
      'priority': ?priority,
      'tag': ?tag,
      'ttl': ?ttl,
      'type': ?type,
      'value': ?value,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      flags: pulumi.decodeOptionalInput(map['flags'], pulumi.decodeInt),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
