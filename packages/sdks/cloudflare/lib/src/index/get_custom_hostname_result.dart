// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostname_filter.dart';
import 'get_custom_hostname_ownership_verification.dart';
import 'get_custom_hostname_ownership_verification_http.dart';
import 'get_custom_hostname_ssl.dart';

/// Result data returned by getCustomHostname.
class const GetCustomHostnameResult({
  /// This is the time the hostname was created.
  final String? createdAt,

  /// Custom hostname identifier tag.
  final String? customHostnameId,

  /// Unique key/value metadata for this hostname. These are per-hostname (customer) settings.
  final Map<String, String>? customMetadata,

  /// a valid hostname that’s been added to your DNS zone as an A, AAAA, or CNAME record.
  final String? customOriginServer,

  /// A hostname that will be sent to your custom origin server as SNI for TLS handshake. This can be a valid subdomain of the zone or custom origin server name or the string ':request*host*header:' which will cause the host header in the request to be used as SNI. Not configurable with default/fallback origin server.
  final String? customOriginSni,
  final GetCustomHostnameFilter? filter,

  /// The custom hostname that will point to your hostname via CNAME.
  final String? hostname,

  /// Custom hostname identifier tag.
  final String? id,

  /// This is a record which can be placed to activate a hostname.
  final GetCustomHostnameOwnershipVerification? ownershipVerification,

  /// This presents the token to be served by the given http url to activate a hostname.
  final GetCustomHostnameOwnershipVerificationHttp? ownershipVerificationHttp,
  final GetCustomHostnameSsl? ssl,

  /// Status of the hostname's activation.
  /// Available values: "active", "pending", "active*redeploying", "moved", "pending*deletion", "deleted", "pending*blocked", "pending*migration", "pending*provisioned", "test*pending", "test*active", "test*active*apex", "test*blocked", "testFailed", "provisioned", "blocked".
  final String? status,

  /// These are errors that were encountered while trying to activate a hostname.
  final List<String>? verificationErrors,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'customHostnameId': ?customHostnameId,
      'customMetadata': ?customMetadata,
      'customOriginServer': ?customOriginServer,
      'customOriginSni': ?customOriginSni,
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'id': ?id,
      'ownershipVerification': ?ownershipVerification?.toMap(),
      'ownershipVerificationHttp': ?ownershipVerificationHttp?.toMap(),
      'ssl': ?ssl?.toMap(),
      'status': ?status,
      'verificationErrors': ?verificationErrors,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      customHostnameId: pulumi.decodeOptional(
        map['customHostnameId'],
        pulumi.decodeString,
      ),
      customMetadata: pulumi.decodeOptional(
        map['customMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customOriginServer: pulumi.decodeOptional(
        map['customOriginServer'],
        pulumi.decodeString,
      ),
      customOriginSni: pulumi.decodeOptional(
        map['customOriginSni'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetCustomHostnameFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ownershipVerification: pulumi.decodeNullableObject(
        map['ownershipVerification'],
        GetCustomHostnameOwnershipVerification.fromMap,
      ),
      ownershipVerificationHttp: pulumi.decodeNullableObject(
        map['ownershipVerificationHttp'],
        GetCustomHostnameOwnershipVerificationHttp.fromMap,
      ),
      ssl: pulumi.decodeNullableObject(
        map['ssl'],
        GetCustomHostnameSsl.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      verificationErrors: pulumi.decodeOptional(
        map['verificationErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
