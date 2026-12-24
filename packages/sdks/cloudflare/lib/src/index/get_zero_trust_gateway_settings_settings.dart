// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_settings_settings_activity_log.dart';
import 'get_zero_trust_gateway_settings_settings_antivirus.dart';
import 'get_zero_trust_gateway_settings_settings_block_page.dart';
import 'get_zero_trust_gateway_settings_settings_body_scanning.dart';
import 'get_zero_trust_gateway_settings_settings_browser_isolation.dart';
import 'get_zero_trust_gateway_settings_settings_certificate.dart';
import 'get_zero_trust_gateway_settings_settings_custom_certificate.dart';
import 'get_zero_trust_gateway_settings_settings_extended_email_matching.dart';
import 'get_zero_trust_gateway_settings_settings_fips.dart';
import 'get_zero_trust_gateway_settings_settings_host_selector.dart';
import 'get_zero_trust_gateway_settings_settings_inspection.dart';
import 'get_zero_trust_gateway_settings_settings_protocol_detection.dart';
import 'get_zero_trust_gateway_settings_settings_regions.dart';
import 'get_zero_trust_gateway_settings_settings_sandbox.dart';
import 'get_zero_trust_gateway_settings_settings_tls_decrypt.dart';

class const GetZeroTrustGatewaySettingsSettings({
  /// Specify activity log settings.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsActivityLog>
  activityLog,

  /// Specify anti-virus settings.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsAntivirus>
  antivirus,

  /// Specify block page layout settings.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsBlockPage>
  blockPage,

  /// Specify the DLP inspection mode.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsBodyScanning>
  bodyScanning,

  /// Specify Clientless Browser Isolation settings.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsBrowserIsolation
  >
  browserIsolation,

  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsCertificate>
  certificate,

  /// Specify custom certificate settings for BYO-PKI. This field is deprecated; use `certificate` instead.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsCustomCertificate
  >
  customCertificate,

  /// Configures user email settings for firewall policies. When you enable this, the system standardizes email addresses in the identity portion of the rule to match extended email variants in firewall policies. When you disable this setting, the system matches email addresses exactly as you provide them. Enable this setting if your email uses `.` or `+` modifiers.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsExtendedEmailMatching
  >
  extendedEmailMatching,

  /// Specify FIPS settings.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsFips> fips,

  /// Enable host selection in egress policies.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsHostSelector>
  hostSelector,

  /// Define the proxy inspection mode.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsInspection>
  inspection,

  /// Account-level cap on DNS response TTLs, in seconds. Gateway rewrites DNS responses so returned record TTLs do not exceed this value. Null means no cap. Each DNS location can inherit, override, or disable it through the location `maxTtl` setting.
  required final pulumi.Input<int> maxTtlSecs,

  /// Specify whether to detect protocols from the initial bytes of client traffic.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsProtocolDetection
  >
  protocolDetection,

  /// Specify per-region TLS interception and certificate settings for Gateway, keyed by Data Localization Suite region key. Relies on the Zero Trust account region setting  (`GET`/`PUT /accounts/{account_id}/zerotrust/region`) - the account must select a region before Gateway applies these settings for it.
  required final pulumi.Input<
    Map<String, GetZeroTrustGatewaySettingsSettingsRegions>
  >
  regions,

  /// Specify whether to enable the sandbox.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsSandbox>
  sandbox,

  /// Specify whether to inspect encrypted HTTP traffic.
  required final pulumi.Input<GetZeroTrustGatewaySettingsSettingsTlsDecrypt>
  tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityLog':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsActivityLog,
            Map<String, dynamic>
          >(activityLog, (value) => value.toMap()),
      'antivirus':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsAntivirus,
            Map<String, dynamic>
          >(antivirus, (value) => value.toMap()),
      'blockPage':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsBlockPage,
            Map<String, dynamic>
          >(blockPage, (value) => value.toMap()),
      'bodyScanning':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsBodyScanning,
            Map<String, dynamic>
          >(bodyScanning, (value) => value.toMap()),
      'browserIsolation':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsBrowserIsolation,
            Map<String, dynamic>
          >(browserIsolation, (value) => value.toMap()),
      'certificate':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'customCertificate':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsCustomCertificate,
            Map<String, dynamic>
          >(customCertificate, (value) => value.toMap()),
      'extendedEmailMatching':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsExtendedEmailMatching,
            Map<String, dynamic>
          >(extendedEmailMatching, (value) => value.toMap()),
      'fips':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsFips,
            Map<String, dynamic>
          >(fips, (value) => value.toMap()),
      'hostSelector':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsHostSelector,
            Map<String, dynamic>
          >(hostSelector, (value) => value.toMap()),
      'inspection':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsInspection,
            Map<String, dynamic>
          >(inspection, (value) => value.toMap()),
      'maxTtlSecs': maxTtlSecs,
      'protocolDetection':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsProtocolDetection,
            Map<String, dynamic>
          >(protocolDetection, (value) => value.toMap()),
      'regions':
          pulumi.Input.mapInputValue<
            Map<String, GetZeroTrustGatewaySettingsSettingsRegions>,
            Map<String, Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetZeroTrustGatewaySettingsSettingsRegions,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandbox':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsSandbox,
            Map<String, dynamic>
          >(sandbox, (value) => value.toMap()),
      'tlsDecrypt':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityLog: pulumi.decodeObjectInput(
        map['activityLog'],
        GetZeroTrustGatewaySettingsSettingsActivityLog.fromMap,
      ),
      antivirus: pulumi.decodeObjectInput(
        map['antivirus'],
        GetZeroTrustGatewaySettingsSettingsAntivirus.fromMap,
      ),
      blockPage: pulumi.decodeObjectInput(
        map['blockPage'],
        GetZeroTrustGatewaySettingsSettingsBlockPage.fromMap,
      ),
      bodyScanning: pulumi.decodeObjectInput(
        map['bodyScanning'],
        GetZeroTrustGatewaySettingsSettingsBodyScanning.fromMap,
      ),
      browserIsolation: pulumi.decodeObjectInput(
        map['browserIsolation'],
        GetZeroTrustGatewaySettingsSettingsBrowserIsolation.fromMap,
      ),
      certificate: pulumi.decodeObjectInput(
        map['certificate'],
        GetZeroTrustGatewaySettingsSettingsCertificate.fromMap,
      ),
      customCertificate: pulumi.decodeObjectInput(
        map['customCertificate'],
        GetZeroTrustGatewaySettingsSettingsCustomCertificate.fromMap,
      ),
      extendedEmailMatching: pulumi.decodeObjectInput(
        map['extendedEmailMatching'],
        GetZeroTrustGatewaySettingsSettingsExtendedEmailMatching.fromMap,
      ),
      fips: pulumi.decodeObjectInput(
        map['fips'],
        GetZeroTrustGatewaySettingsSettingsFips.fromMap,
      ),
      hostSelector: pulumi.decodeObjectInput(
        map['hostSelector'],
        GetZeroTrustGatewaySettingsSettingsHostSelector.fromMap,
      ),
      inspection: pulumi.decodeObjectInput(
        map['inspection'],
        GetZeroTrustGatewaySettingsSettingsInspection.fromMap,
      ),
      maxTtlSecs: pulumi.decodeInput(map['maxTtlSecs'], pulumi.decodeInt),
      protocolDetection: pulumi.decodeObjectInput(
        map['protocolDetection'],
        GetZeroTrustGatewaySettingsSettingsProtocolDetection.fromMap,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetZeroTrustGatewaySettingsSettingsRegions.fromMap,
        ),
      ),
      sandbox: pulumi.decodeObjectInput(
        map['sandbox'],
        GetZeroTrustGatewaySettingsSettingsSandbox.fromMap,
      ),
      tlsDecrypt: pulumi.decodeObjectInput(
        map['tlsDecrypt'],
        GetZeroTrustGatewaySettingsSettingsTlsDecrypt.fromMap,
      ),
    );
  }
}
