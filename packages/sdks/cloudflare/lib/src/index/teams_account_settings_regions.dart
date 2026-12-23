// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'teams_account_settings_regions_certificate.dart';
import 'teams_account_settings_regions_tls_decrypt.dart';

class TeamsAccountSettingsRegions {
  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<TeamsAccountSettingsRegionsCertificate?>? certificate;
  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<TeamsAccountSettingsRegionsTlsDecrypt?>? tlsDecrypt;

  /// Creates a new [TeamsAccountSettingsRegions].
  /// [certificate] Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  /// [tlsDecrypt] Specify whether to inspect encrypted HTTP traffic.
  const TeamsAccountSettingsRegions({
    this.certificate,
    this.tlsDecrypt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?pulumi.Input.mapOptionalInputValue<TeamsAccountSettingsRegionsCertificate, Map<String, dynamic>>(certificate, (value) => value.toMap()),
      'tlsDecrypt': ?pulumi.Input.mapOptionalInputValue<TeamsAccountSettingsRegionsTlsDecrypt, Map<String, dynamic>>(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory TeamsAccountSettingsRegions.fromMap(Map<String, dynamic> map) {
    return TeamsAccountSettingsRegions(
      certificate: (() { final guardedValue = map['certificate']; if (guardedValue == null) return null; return pulumi.Input.fromValue(TeamsAccountSettingsRegionsCertificate.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      tlsDecrypt: (() { final guardedValue = map['tlsDecrypt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(TeamsAccountSettingsRegionsTlsDecrypt.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
