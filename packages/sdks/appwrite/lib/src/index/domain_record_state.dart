import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DomainRecord resources.
class const DomainRecordState({
  /// A comment explaining what the record is for.
  final pulumi.Input<String?>? comment,

  /// The record creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The name of the domain whose zone holds the record.
  final pulumi.Input<String?>? domain,

  /// The ID of the domain whose zone holds the record. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainId,

  /// Whether Appwrite manages the record. Locked records cannot be changed or deleted, so they cannot be managed by Terraform; a record this resource creates is never locked.
  final pulumi.Input<bool?>? locked,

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
  final pulumi.Input<String?>? type,

  /// The record last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The record value: an IPv4 address for A, an IPv6 address for AAAA, a host name for ALIAS, CNAME, MX, NS and SRV, a CAA value such as 0 issue "letsencrypt.org", or the text of a TXT record. TXT values may be up to 16384 characters, others up to 255.
  final pulumi.Input<String?>? value,

  /// The weight used to share load between SRV targets of equal priority, from 0 to 65535. Required for SRV records and not accepted for other types.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'domainId': ?domainId,
      'locked': ?locked,
      'name': ?name,
      'organizationId': ?organizationId,
      'port': ?port,
      'priority': ?priority,
      'ttl': ?ttl,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'value': ?value,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
