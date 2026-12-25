import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_domain_record_domain_record_args_doc}
/// The set of arguments for DomainRecord.
/// {@endtemplate}
/// {@macro pulumi_index_domain_record_domain_record_args_doc}
class const DomainRecordArgs({
  /// A comment explaining what the record is for.
  final pulumi.Input<String?>? comment,

  /// The ID of the domain whose zone holds the record. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainId,

  /// The record name relative to the domain, such as www, or @ for the domain itself. A full name ending in the domain is also accepted. For SRV records, the service and protocol, such as _sip._tcp.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The port the SRV target serves on, from 0 to 65535. Required for SRV records and not accepted for other types.
  final pulumi.Input<int?>? port,

  /// The record priority, from 0 to 65535. Lower values are tried first. Required for MX and SRV records and not accepted for other types.
  final pulumi.Input<int?>? priority,

  /// Time to live, in seconds. Defaults to 3600.
  final pulumi.Input<int?>? ttl,

  /// The record type: A, AAAA, ALIAS, CAA, CNAME, HTTPS, MX, NS, SRV, TXT. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// The record value: an IPv4 address for A, an IPv6 address for AAAA, a host name for ALIAS, CNAME, MX, NS and SRV, a CAA value such as 0 issue "letsencrypt.org", or the text of a TXT record. TXT values may be up to 16384 characters, others up to 255.
  required final pulumi.Input<String> value,

  /// The weight used to share load between SRV targets of equal priority, from 0 to 65535. Required for SRV records and not accepted for other types.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'domainId': domainId,
      'name': ?name,
      'organizationId': ?organizationId,
      'port': ?port,
      'priority': ?priority,
      'ttl': ?ttl,
      'type': type,
      'value': value,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
