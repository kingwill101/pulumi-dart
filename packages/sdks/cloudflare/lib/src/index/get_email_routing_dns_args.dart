// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_routing_dns_get_email_routing_dns_args_doc}
/// Arguments for getEmailRoutingDns.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_routing_dns_get_email_routing_dns_args_doc}
class const GetEmailRoutingDnsArgs({
  /// Deprecated. When supplied, the response shape differs from the documented default and is not modeled in generated SDKs. Do not rely on this parameter.
  final pulumi.Input<String?>? subdomain,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subdomain': ?subdomain, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
