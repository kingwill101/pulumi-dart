// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_hostname_ssl.dart';

/// {@template pulumi_index_custom_hostname_custom_hostname_args_doc}
/// The set of arguments for CustomHostname.
/// {@endtemplate}
/// {@macro pulumi_index_custom_hostname_custom_hostname_args_doc}
class const CustomHostnameArgs({
  /// Unique key/value metadata for this hostname. These are per-hostname (customer) settings.
  final pulumi.Input<Map<String, String>?>? customMetadata,

  /// a valid hostname that’s been added to your DNS zone as an A, AAAA, or CNAME record.
  final pulumi.Input<String?>? customOriginServer,

  /// A hostname that will be sent to your custom origin server as SNI for TLS handshake. This can be a valid subdomain of the zone or custom origin server name or the string ':request*host*header:' which will cause the host header in the request to be used as SNI. Not configurable with default/fallback origin server.
  final pulumi.Input<String?>? customOriginSni,

  /// The custom hostname that will point to your hostname via CNAME.
  required final pulumi.Input<String> hostname,

  /// SSL properties used when creating the custom hostname.
  final pulumi.Input<CustomHostnameSsl?>? ssl,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetadata': ?customMetadata,
      'customOriginServer': ?customOriginServer,
      'customOriginSni': ?customOriginSni,
      'hostname': hostname,
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            CustomHostnameSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetadata: pulumi.decodeOptionalInput(
        map['customMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customOriginServer: pulumi.decodeOptionalInput(
        map['customOriginServer'],
        pulumi.decodeString,
      ),
      customOriginSni: pulumi.decodeOptionalInput(
        map['customOriginSni'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        CustomHostnameSsl.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
