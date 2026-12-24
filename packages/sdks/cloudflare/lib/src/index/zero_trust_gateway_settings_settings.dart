// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_settings_settings_activity_log.dart';
import 'zero_trust_gateway_settings_settings_antivirus.dart';
import 'zero_trust_gateway_settings_settings_block_page.dart';
import 'zero_trust_gateway_settings_settings_body_scanning.dart';
import 'zero_trust_gateway_settings_settings_browser_isolation.dart';
import 'zero_trust_gateway_settings_settings_certificate.dart';
import 'zero_trust_gateway_settings_settings_custom_certificate.dart';
import 'zero_trust_gateway_settings_settings_extended_email_matching.dart';
import 'zero_trust_gateway_settings_settings_fips.dart';
import 'zero_trust_gateway_settings_settings_host_selector.dart';
import 'zero_trust_gateway_settings_settings_inspection.dart';
import 'zero_trust_gateway_settings_settings_protocol_detection.dart';
import 'zero_trust_gateway_settings_settings_regions.dart';
import 'zero_trust_gateway_settings_settings_sandbox.dart';
import 'zero_trust_gateway_settings_settings_tls_decrypt.dart';

class const ZeroTrustGatewaySettingsSettings({
  /// Specify activity log settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsActivityLog?>? activityLog,

  /// Specify anti-virus settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsAntivirus?>? antivirus,

  /// Specify block page layout settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsBlockPage?>? blockPage,

  /// Specify the DLP inspection mode.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsBodyScanning?>?
  bodyScanning,

  /// Specify Clientless Browser Isolation settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsBrowserIsolation?>?
  browserIsolation,

  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsCertificate?>? certificate,

  /// Specify custom certificate settings for BYO-PKI. This field is deprecated; use `certificate` instead.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsCustomCertificate?>?
  customCertificate,

  /// Configures user email settings for firewall policies. When you enable this, the system standardizes email addresses in the identity portion of the rule to match extended email variants in firewall policies. When you disable this setting, the system matches email addresses exactly as you provide them. Enable this setting if your email uses `.` or `+` modifiers.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsExtendedEmailMatching?>?
  extendedEmailMatching,

  /// Specify FIPS settings.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsFips?>? fips,

  /// Enable host selection in egress policies.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsHostSelector?>?
  hostSelector,

  /// Define the proxy inspection mode.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsInspection?>? inspection,

  /// Account-level cap on DNS response TTLs, in seconds. Gateway rewrites DNS responses so returned record TTLs do not exceed this value. Null means no cap. Each DNS location can inherit, override, or disable it through the location `maxTtl` setting.
  final pulumi.Input<int?>? maxTtlSecs,

  /// Specify whether to detect protocols from the initial bytes of client traffic.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsProtocolDetection?>?
  protocolDetection,

  /// Specify per-region TLS interception and certificate settings for Gateway, keyed by Data Localization Suite region key. Relies on the Zero Trust account region setting  (`GET`/`PUT /accounts/{account_id}/zerotrust/region`) - the account must select a region before Gateway applies these settings for it.
  final pulumi.Input<Map<String, ZeroTrustGatewaySettingsSettingsRegions>?>?
  regions,

  /// Specify whether to enable the sandbox.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsSandbox?>? sandbox,

  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsTlsDecrypt?>? tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityLog':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsActivityLog,
            Map<String, dynamic>
          >(activityLog, (value) => value.toMap()),
      'antivirus':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsAntivirus,
            Map<String, dynamic>
          >(antivirus, (value) => value.toMap()),
      'blockPage':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsBlockPage,
            Map<String, dynamic>
          >(blockPage, (value) => value.toMap()),
      'bodyScanning':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsBodyScanning,
            Map<String, dynamic>
          >(bodyScanning, (value) => value.toMap()),
      'browserIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsBrowserIsolation,
            Map<String, dynamic>
          >(browserIsolation, (value) => value.toMap()),
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'customCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsCustomCertificate,
            Map<String, dynamic>
          >(customCertificate, (value) => value.toMap()),
      'extendedEmailMatching':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsExtendedEmailMatching,
            Map<String, dynamic>
          >(extendedEmailMatching, (value) => value.toMap()),
      'fips':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsFips,
            Map<String, dynamic>
          >(fips, (value) => value.toMap()),
      'hostSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsHostSelector,
            Map<String, dynamic>
          >(hostSelector, (value) => value.toMap()),
      'inspection':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsInspection,
            Map<String, dynamic>
          >(inspection, (value) => value.toMap()),
      'maxTtlSecs': ?maxTtlSecs,
      'protocolDetection':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsProtocolDetection,
            Map<String, dynamic>
          >(protocolDetection, (value) => value.toMap()),
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ZeroTrustGatewaySettingsSettingsRegions>,
            Map<String, Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ZeroTrustGatewaySettingsSettingsRegions,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandbox':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsSandbox,
            Map<String, dynamic>
          >(sandbox, (value) => value.toMap()),
      'tlsDecrypt':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityLog: pulumi.decodeOptionalObjectInput(
        map['activityLog'],
        ZeroTrustGatewaySettingsSettingsActivityLog.fromMap,
      ),
      antivirus: pulumi.decodeOptionalObjectInput(
        map['antivirus'],
        ZeroTrustGatewaySettingsSettingsAntivirus.fromMap,
      ),
      blockPage: pulumi.decodeOptionalObjectInput(
        map['blockPage'],
        ZeroTrustGatewaySettingsSettingsBlockPage.fromMap,
      ),
      bodyScanning: pulumi.decodeOptionalObjectInput(
        map['bodyScanning'],
        ZeroTrustGatewaySettingsSettingsBodyScanning.fromMap,
      ),
      browserIsolation: pulumi.decodeOptionalObjectInput(
        map['browserIsolation'],
        ZeroTrustGatewaySettingsSettingsBrowserIsolation.fromMap,
      ),
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        ZeroTrustGatewaySettingsSettingsCertificate.fromMap,
      ),
      customCertificate: pulumi.decodeOptionalObjectInput(
        map['customCertificate'],
        ZeroTrustGatewaySettingsSettingsCustomCertificate.fromMap,
      ),
      extendedEmailMatching: pulumi.decodeOptionalObjectInput(
        map['extendedEmailMatching'],
        ZeroTrustGatewaySettingsSettingsExtendedEmailMatching.fromMap,
      ),
      fips: pulumi.decodeOptionalObjectInput(
        map['fips'],
        ZeroTrustGatewaySettingsSettingsFips.fromMap,
      ),
      hostSelector: pulumi.decodeOptionalObjectInput(
        map['hostSelector'],
        ZeroTrustGatewaySettingsSettingsHostSelector.fromMap,
      ),
      inspection: pulumi.decodeOptionalObjectInput(
        map['inspection'],
        ZeroTrustGatewaySettingsSettingsInspection.fromMap,
      ),
      maxTtlSecs: pulumi.decodeOptionalInput(
        map['maxTtlSecs'],
        pulumi.decodeInt,
      ),
      protocolDetection: pulumi.decodeOptionalObjectInput(
        map['protocolDetection'],
        ZeroTrustGatewaySettingsSettingsProtocolDetection.fromMap,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeObjectMap(
          value,
          ZeroTrustGatewaySettingsSettingsRegions.fromMap,
        ),
      ),
      sandbox: pulumi.decodeOptionalObjectInput(
        map['sandbox'],
        ZeroTrustGatewaySettingsSettingsSandbox.fromMap,
      ),
      tlsDecrypt: pulumi.decodeOptionalObjectInput(
        map['tlsDecrypt'],
        ZeroTrustGatewaySettingsSettingsTlsDecrypt.fromMap,
      ),
    );
  }
}
