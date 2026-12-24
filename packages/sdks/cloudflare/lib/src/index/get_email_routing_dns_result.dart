// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_dns_dn.dart';

/// Result data returned by getEmailRoutingDns.
class const GetEmailRoutingDnsResult({
  final List<GetEmailRoutingDnsDn>? dns,

  /// Identifier.
  final String? id,

  /// Deprecated. When supplied, the response shape differs from the documented default and is not modeled in generated SDKs. Do not rely on this parameter.
  final String? subdomain,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dns': ?switch (dns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEmailRoutingDnsDn, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'subdomain': ?subdomain,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeOptional(
        map['dns'],
        (value) => pulumi.decodeObjectList(value, GetEmailRoutingDnsDn.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      subdomain: pulumi.decodeOptional(map['subdomain'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
