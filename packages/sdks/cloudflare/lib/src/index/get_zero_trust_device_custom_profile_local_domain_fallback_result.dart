// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustDeviceCustomProfileLocalDomainFallback.
class const GetZeroTrustDeviceCustomProfileLocalDomainFallbackResult({
  final String? accountId,

  /// A description of the fallback domain, displayed in the client UI.
  final String? description,

  /// A list of IP addresses to handle domain resolution.
  final List<String>? dnsServers,

  /// The ID of this resource.
  final String? id,
  final String? policyId,

  /// The domain suffix to match when resolving locally.
  final String? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'dnsServers': ?dnsServers,
      'id': ?id,
      'policyId': ?policyId,
      'suffix': ?suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      suffix: pulumi.decodeOptional(map['suffix'], pulumi.decodeString),
    );
  }
}
