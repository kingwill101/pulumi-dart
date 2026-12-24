// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDomain.
class const GetDomainResult({
  /// The uniform resource name of the domain
  final String? domainUrn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The TTL of the domain.
  final int? ttl,

  /// The zone file of the domain.
  final String? zoneFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainUrn': ?domainUrn,
      'id': ?id,
      'name': ?name,
      'ttl': ?ttl,
      'zoneFile': ?zoneFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUrn: pulumi.decodeOptional(map['domainUrn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      zoneFile: pulumi.decodeOptional(map['zoneFile'], pulumi.decodeString),
    );
  }
}
