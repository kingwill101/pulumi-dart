// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostnames_hostname.dart';
import 'get_custom_hostnames_result.dart';

/// Result data returned by getCustomHostnames.
class const GetCustomHostnamesInvokeResult({
  /// Filter by the certificate authority that issued the SSL certificate.
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final String? certificateAuthority,

  /// Filter by custom origin server name.
  final String? customOriginServer,

  /// Direction to order hostnames.
  /// Available values: "asc", "desc".
  final String? direction,
  final GetCustomHostnamesHostname? hostname,

  /// Filter by the hostname's activation status.
  /// Available values: "active", "pending", "active*redeploying", "moved", "pending*deletion", "deleted", "pending*blocked", "pending*migration", "pending*provisioned", "test*pending", "test*active", "test*active*apex", "test*blocked", "testFailed", "provisioned", "blocked".
  final String? hostnameStatus,

  /// Hostname ID to match against. This ID was generated and returned during the initial customHostname creation. This parameter cannot be used with the 'hostname', 'hostname.exact', 'hostname.contain', or 'hostname.startsWith' parameters.
  final String? id,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to order hostnames by.
  /// Available values: "ssl", "sslStatus".
  final String? order,

  /// The items returned by the data source
  final List<GetCustomHostnamesResult>? results,

  /// Whether to filter hostnames based on if they have SSL enabled.
  /// Available values: 0, 1.
  final int? ssl,

  /// Filter by SSL certificate status.
  /// Available values: "initializing", "pending*validation", "deleted", "pending*issuance", "pending*deployment", "pending*deletion", "pending*expiration", "expired", "active", "initializing*timed*out", "validation*timed*out", "issuance*timed*out", "deployment*timed*out", "deletion*timed*out", "pending*cleanup", "staging*deployment", "staging*active", "deactivating", "inactive", "backup*issued", "holding*deployment".
  final String? sslStatus,

  /// Filter by whether the custom hostname is a wildcard hostname.
  final bool? wildcard,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'customOriginServer': ?customOriginServer,
      'direction': ?direction,
      'hostname': ?hostname?.toMap(),
      'hostnameStatus': ?hostnameStatus,
      'id': ?id,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomHostnamesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ssl': ?ssl,
      'sslStatus': ?sslStatus,
      'wildcard': ?wildcard,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptional(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      customOriginServer: pulumi.decodeOptional(
        map['customOriginServer'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      hostname: pulumi.decodeNullableObject(
        map['hostname'],
        GetCustomHostnamesHostname.fromMap,
      ),
      hostnameStatus: pulumi.decodeOptional(
        map['hostnameStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetCustomHostnamesResult.fromMap),
      ),
      ssl: pulumi.decodeOptional(map['ssl'], pulumi.decodeInt),
      sslStatus: pulumi.decodeOptional(map['sslStatus'], pulumi.decodeString),
      wildcard: pulumi.decodeOptional(map['wildcard'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
