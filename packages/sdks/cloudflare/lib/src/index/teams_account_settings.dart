// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_account_settings_activity_log.dart';
import 'teams_account_settings_antivirus.dart';
import 'teams_account_settings_block_page.dart';
import 'teams_account_settings_body_scanning.dart';
import 'teams_account_settings_browser_isolation.dart';
import 'teams_account_settings_certificate.dart';
import 'teams_account_settings_custom_certificate.dart';
import 'teams_account_settings_extended_email_matching.dart';
import 'teams_account_settings_fips.dart';
import 'teams_account_settings_host_selector.dart';
import 'teams_account_settings_inspection.dart';
import 'teams_account_settings_protocol_detection.dart';
import 'teams_account_settings_regions.dart';
import 'teams_account_settings_sandbox.dart';
import 'teams_account_settings_tls_decrypt.dart';

class const TeamsAccountSettings({
  /// Specify activity log settings.
  final pulumi.Input<TeamsAccountSettingsActivityLog?>? activityLog,

  /// Specify anti-virus settings.
  final pulumi.Input<TeamsAccountSettingsAntivirus?>? antivirus,

  /// Specify block page layout settings.
  final pulumi.Input<TeamsAccountSettingsBlockPage?>? blockPage,

  /// Specify the DLP inspection mode.
  final pulumi.Input<TeamsAccountSettingsBodyScanning?>? bodyScanning,

  /// Specify Clientless Browser Isolation settings.
  final pulumi.Input<TeamsAccountSettingsBrowserIsolation?>? browserIsolation,

  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<TeamsAccountSettingsCertificate?>? certificate,

  /// Specify custom certificate settings for BYO-PKI. This field is deprecated; use `certificate` instead.
  final pulumi.Input<TeamsAccountSettingsCustomCertificate?>? customCertificate,

  /// Configures user email settings for firewall policies. When you enable this, the system standardizes email addresses in the identity portion of the rule to match extended email variants in firewall policies. When you disable this setting, the system matches email addresses exactly as you provide them. Enable this setting if your email uses `.` or `+` modifiers.
  final pulumi.Input<TeamsAccountSettingsExtendedEmailMatching?>?
  extendedEmailMatching,

  /// Specify FIPS settings.
  final pulumi.Input<TeamsAccountSettingsFips?>? fips,

  /// Enable host selection in egress policies.
  final pulumi.Input<TeamsAccountSettingsHostSelector?>? hostSelector,

  /// Define the proxy inspection mode.
  final pulumi.Input<TeamsAccountSettingsInspection?>? inspection,

  /// Account-level cap on DNS response TTLs, in seconds. Gateway rewrites DNS responses so returned record TTLs do not exceed this value. Null means no cap. Each DNS location can inherit, override, or disable it through the location `maxTtl` setting.
  final pulumi.Input<int?>? maxTtlSecs,

  /// Specify whether to detect protocols from the initial bytes of client traffic.
  final pulumi.Input<TeamsAccountSettingsProtocolDetection?>? protocolDetection,

  /// Specify per-region TLS interception and certificate settings for Gateway, keyed by Data Localization Suite region key. Relies on the Zero Trust account region setting  (`GET`/`PUT /accounts/{account_id}/zerotrust/region`) - the account must select a region before Gateway applies these settings for it.
  final pulumi.Input<Map<String, TeamsAccountSettingsRegions>?>? regions,

  /// Specify whether to enable the sandbox.
  final pulumi.Input<TeamsAccountSettingsSandbox?>? sandbox,

  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<TeamsAccountSettingsTlsDecrypt?>? tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityLog':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsActivityLog,
            Map<String, dynamic>
          >(activityLog, (value) => value.toMap()),
      'antivirus':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsAntivirus,
            Map<String, dynamic>
          >(antivirus, (value) => value.toMap()),
      'blockPage':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsBlockPage,
            Map<String, dynamic>
          >(blockPage, (value) => value.toMap()),
      'bodyScanning':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsBodyScanning,
            Map<String, dynamic>
          >(bodyScanning, (value) => value.toMap()),
      'browserIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsBrowserIsolation,
            Map<String, dynamic>
          >(browserIsolation, (value) => value.toMap()),
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'customCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsCustomCertificate,
            Map<String, dynamic>
          >(customCertificate, (value) => value.toMap()),
      'extendedEmailMatching':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsExtendedEmailMatching,
            Map<String, dynamic>
          >(extendedEmailMatching, (value) => value.toMap()),
      'fips':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsFips,
            Map<String, dynamic>
          >(fips, (value) => value.toMap()),
      'hostSelector':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsHostSelector,
            Map<String, dynamic>
          >(hostSelector, (value) => value.toMap()),
      'inspection':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsInspection,
            Map<String, dynamic>
          >(inspection, (value) => value.toMap()),
      'maxTtlSecs': ?maxTtlSecs,
      'protocolDetection':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsProtocolDetection,
            Map<String, dynamic>
          >(protocolDetection, (value) => value.toMap()),
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TeamsAccountSettingsRegions>,
            Map<String, Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TeamsAccountSettingsRegions,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandbox':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsSandbox,
            Map<String, dynamic>
          >(sandbox, (value) => value.toMap()),
      'tlsDecrypt':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettingsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityLog: pulumi.decodeOptionalObjectInput(
        map['activityLog'],
        TeamsAccountSettingsActivityLog.fromMap,
      ),
      antivirus: pulumi.decodeOptionalObjectInput(
        map['antivirus'],
        TeamsAccountSettingsAntivirus.fromMap,
      ),
      blockPage: pulumi.decodeOptionalObjectInput(
        map['blockPage'],
        TeamsAccountSettingsBlockPage.fromMap,
      ),
      bodyScanning: pulumi.decodeOptionalObjectInput(
        map['bodyScanning'],
        TeamsAccountSettingsBodyScanning.fromMap,
      ),
      browserIsolation: pulumi.decodeOptionalObjectInput(
        map['browserIsolation'],
        TeamsAccountSettingsBrowserIsolation.fromMap,
      ),
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        TeamsAccountSettingsCertificate.fromMap,
      ),
      customCertificate: pulumi.decodeOptionalObjectInput(
        map['customCertificate'],
        TeamsAccountSettingsCustomCertificate.fromMap,
      ),
      extendedEmailMatching: pulumi.decodeOptionalObjectInput(
        map['extendedEmailMatching'],
        TeamsAccountSettingsExtendedEmailMatching.fromMap,
      ),
      fips: pulumi.decodeOptionalObjectInput(
        map['fips'],
        TeamsAccountSettingsFips.fromMap,
      ),
      hostSelector: pulumi.decodeOptionalObjectInput(
        map['hostSelector'],
        TeamsAccountSettingsHostSelector.fromMap,
      ),
      inspection: pulumi.decodeOptionalObjectInput(
        map['inspection'],
        TeamsAccountSettingsInspection.fromMap,
      ),
      maxTtlSecs: pulumi.decodeOptionalInput(
        map['maxTtlSecs'],
        pulumi.decodeInt,
      ),
      protocolDetection: pulumi.decodeOptionalObjectInput(
        map['protocolDetection'],
        TeamsAccountSettingsProtocolDetection.fromMap,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) =>
            pulumi.decodeObjectMap(value, TeamsAccountSettingsRegions.fromMap),
      ),
      sandbox: pulumi.decodeOptionalObjectInput(
        map['sandbox'],
        TeamsAccountSettingsSandbox.fromMap,
      ),
      tlsDecrypt: pulumi.decodeOptionalObjectInput(
        map['tlsDecrypt'],
        TeamsAccountSettingsTlsDecrypt.fromMap,
      ),
    );
  }
}
