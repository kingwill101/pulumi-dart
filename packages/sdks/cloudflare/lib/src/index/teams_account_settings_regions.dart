// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_account_settings_regions_certificate.dart';
import 'teams_account_settings_regions_tls_decrypt.dart';

class const TeamsAccountSettingsRegions({
  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<TeamsAccountSettingsRegionsCertificate?>? certificate,

  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<TeamsAccountSettingsRegionsTlsDecrypt?>? tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsRegionsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'tlsDecrypt':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsRegionsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        TeamsAccountSettingsRegionsCertificate.fromMap,
      ),
      tlsDecrypt: pulumi.decodeOptionalObjectInput(
        map['tlsDecrypt'],
        TeamsAccountSettingsRegionsTlsDecrypt.fromMap,
      ),
    );
  }
}
