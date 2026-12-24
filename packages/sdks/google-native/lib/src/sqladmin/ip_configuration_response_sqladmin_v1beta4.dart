// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acl_entry_response_sqladmin_v1beta4.dart';
import 'psc_config_response_sqladmin_v1beta4.dart';

/// IP Management configuration.
class const IpConfigurationResponseSqladminV1beta4({
  /// The name of the allocated ip range for the private ip Cloud SQL instance. For example: "google-managed-services-default". If set, the instance ip will be created in the allocated range. The range name must comply with [RFC 1035](https://tools.ietf.org/html/rfc1035). Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?.`
  required final pulumi.Input<String> allocatedIpRange,

  /// The list of external networks that are allowed to connect to the instance using the IP. In 'CIDR' notation, also known as 'slash' notation (for example: `157.197.200.0/24`).
  required final pulumi.Input<List<AclEntryResponseSqladminV1beta4>>
  authorizedNetworks,

  /// Controls connectivity to private IP instances from Google services, such as BigQuery.
  required final pulumi.Input<bool> enablePrivatePathForGoogleCloudServices,

  /// Whether the instance is assigned a public IP address or not.
  required final pulumi.Input<bool> ipv4Enabled,

  /// The resource link for the VPC network from which the Cloud SQL instance is accessible for private IP. For example, `/projects/myProject/global/networks/default`. This setting can be updated, but it cannot be removed after it is set.
  required final pulumi.Input<String> privateNetwork,

  /// PSC settings for this instance.
  required final pulumi.Input<PscConfigResponseSqladminV1beta4> pscConfig,

  /// Whether SSL/TLS connections over IP are enforced. If set to false, then allow both non-SSL/non-TLS and SSL/TLS connections. For SSL/TLS connections, the client certificate won't be verified. If set to true, then only allow connections encrypted with SSL/TLS and with valid client certificates. If you want to enforce SSL/TLS without enforcing the requirement for valid client certificates, then use the `ssl_mode` flag instead of the legacy `require_ssl` flag.
  required final pulumi.Input<bool> requireSsl,

  /// Specify how SSL/TLS is enforced in database connections. This flag is supported only for PostgreSQL. Use the legacy `require_ssl` flag for enforcing SSL/TLS in MySQL and SQL Server. But, for PostgreSQL, use the `ssl_mode` flag instead of the legacy `require_ssl` flag. To avoid the conflict between those flags in PostgreSQL, only the following value pairs are valid: * `ssl_mode=ALLOW_UNENCRYPTED_AND_ENCRYPTED` and `require_ssl=false` * `ssl_mode=ENCRYPTED_ONLY` and `require_ssl=false` * `ssl_mode=TRUSTED_CLIENT_CERTIFICATE_REQUIRED` and `require_ssl=true` Note that the value of `ssl_mode` gets priority over the value of the legacy `require_ssl`. For example, for the pair `ssl_mode=ENCRYPTED_ONLY, require_ssl=false`, the `ssl_mode=ENCRYPTED_ONLY` means "only accepts SSL connection", while the `require_ssl=false` means "both non-SSL and SSL connections are allowed". The database respects `ssl_mode` in this case and only accepts SSL connections.
  required final pulumi.Input<String> sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': allocatedIpRange,
      'authorizedNetworks':
          pulumi.Input.mapInputValue<
            List<AclEntryResponseSqladminV1beta4>,
            List<Map<String, dynamic>>
          >(
            authorizedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  AclEntryResponseSqladminV1beta4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enablePrivatePathForGoogleCloudServices':
          enablePrivatePathForGoogleCloudServices,
      'ipv4Enabled': ipv4Enabled,
      'privateNetwork': privateNetwork,
      'pscConfig':
          pulumi.Input.mapInputValue<
            PscConfigResponseSqladminV1beta4,
            Map<String, dynamic>
          >(pscConfig, (value) => value.toMap()),
      'requireSsl': requireSsl,
      'sslMode': sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      authorizedNetworks: pulumi.decodeInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          AclEntryResponseSqladminV1beta4.fromMap,
        ),
      ),
      enablePrivatePathForGoogleCloudServices: pulumi.decodeInput(
        map['enablePrivatePathForGoogleCloudServices'],
        pulumi.decodeBool,
      ),
      ipv4Enabled: pulumi.decodeInput(map['ipv4Enabled'], pulumi.decodeBool),
      privateNetwork: pulumi.decodeInput(
        map['privateNetwork'],
        pulumi.decodeString,
      ),
      pscConfig: pulumi.decodeObjectInput(
        map['pscConfig'],
        PscConfigResponseSqladminV1beta4.fromMap,
      ),
      requireSsl: pulumi.decodeInput(map['requireSsl'], pulumi.decodeBool),
      sslMode: pulumi.decodeInput(map['sslMode'], pulumi.decodeString),
    );
  }
}
