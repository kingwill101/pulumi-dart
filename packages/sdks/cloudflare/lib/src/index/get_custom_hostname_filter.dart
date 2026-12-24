// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostname_filter_hostname.dart';

class const GetCustomHostnameFilter({
  /// Filter by the certificate authority that issued the SSL certificate.
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final pulumi.Input<String?>? certificateAuthority,

  /// Filter by custom origin server name.
  final pulumi.Input<String?>? customOriginServer,

  /// Direction to order hostnames.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,
  final pulumi.Input<GetCustomHostnameFilterHostname?>? hostname,

  /// Filter by the hostname's activation status.
  /// Available values: "active", "pending", "active*redeploying", "moved", "pending*deletion", "deleted", "pending*blocked", "pending*migration", "pending*provisioned", "test*pending", "test*active", "test*active*apex", "test*blocked", "testFailed", "provisioned", "blocked".
  final pulumi.Input<String?>? hostnameStatus,

  /// Hostname ID to match against. This ID was generated and returned during the initial customHostname creation. This parameter cannot be used with the 'hostname', 'hostname.exact', 'hostname.contain', or 'hostname.startsWith' parameters.
  final pulumi.Input<String?>? id,

  /// Field to order hostnames by.
  /// Available values: "ssl", "sslStatus".
  required final pulumi.Input<String> order,

  /// Whether to filter hostnames based on if they have SSL enabled.
  /// Available values: 0, 1.
  required final pulumi.Input<int> ssl,

  /// Filter by SSL certificate status.
  /// Available values: "initializing", "pending*validation", "deleted", "pending*issuance", "pending*deployment", "pending*deletion", "pending*expiration", "expired", "active", "initializing*timed*out", "validation*timed*out", "issuance*timed*out", "deployment*timed*out", "deletion*timed*out", "pending*cleanup", "staging*deployment", "staging*active", "deactivating", "inactive", "backup*issued", "holding*deployment".
  final pulumi.Input<String?>? sslStatus,

  /// Filter by whether the custom hostname is a wildcard hostname.
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'customOriginServer': ?customOriginServer,
      'direction': ?direction,
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            GetCustomHostnameFilterHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'hostnameStatus': ?hostnameStatus,
      'id': ?id,
      'order': order,
      'ssl': ssl,
      'sslStatus': ?sslStatus,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      customOriginServer: pulumi.decodeOptionalInput(
        map['customOriginServer'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        GetCustomHostnameFilterHostname.fromMap,
      ),
      hostnameStatus: pulumi.decodeOptionalInput(
        map['hostnameStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      ssl: pulumi.decodeInput(map['ssl'], pulumi.decodeInt),
      sslStatus: pulumi.decodeOptionalInput(
        map['sslStatus'],
        pulumi.decodeString,
      ),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
