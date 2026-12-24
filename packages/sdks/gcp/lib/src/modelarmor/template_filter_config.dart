// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config_filter_rule_settings.dart';
import 'template_filter_config_malicious_uri_filter_settings.dart';
import 'template_filter_config_pi_and_jailbreak_filter_settings.dart';
import 'template_filter_config_rai_settings.dart';
import 'template_filter_config_sdp_settings.dart';

class const TemplateFilterConfig({
  /// Settings for customizing filter rules. Note: This field is not supported in
  /// FloorSetting and Streaming Sanitization APIs.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigFilterRuleSettings?>?
  filterRuleSettings,

  /// Malicious URI filter settings.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigMaliciousUriFilterSettings?>?
  maliciousUriFilterSettings,

  /// Prompt injection and Jailbreak Filter settings.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigPiAndJailbreakFilterSettings?>?
  piAndJailbreakFilterSettings,

  /// Responsible AI Filter settings.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigRaiSettings?>? raiSettings,

  /// Sensitive Data Protection settings.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigSdpSettings?>? sdpSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterRuleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigFilterRuleSettings,
            Map<String, dynamic>
          >(filterRuleSettings, (value) => value.toMap()),
      'maliciousUriFilterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigMaliciousUriFilterSettings,
            Map<String, dynamic>
          >(maliciousUriFilterSettings, (value) => value.toMap()),
      'piAndJailbreakFilterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigPiAndJailbreakFilterSettings,
            Map<String, dynamic>
          >(piAndJailbreakFilterSettings, (value) => value.toMap()),
      'raiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigRaiSettings,
            Map<String, dynamic>
          >(raiSettings, (value) => value.toMap()),
      'sdpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigSdpSettings,
            Map<String, dynamic>
          >(sdpSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterRuleSettings: pulumi.decodeOptionalObjectInput(
        map['filterRuleSettings'],
        TemplateFilterConfigFilterRuleSettings.fromMap,
      ),
      maliciousUriFilterSettings: pulumi.decodeOptionalObjectInput(
        map['maliciousUriFilterSettings'],
        TemplateFilterConfigMaliciousUriFilterSettings.fromMap,
      ),
      piAndJailbreakFilterSettings: pulumi.decodeOptionalObjectInput(
        map['piAndJailbreakFilterSettings'],
        TemplateFilterConfigPiAndJailbreakFilterSettings.fromMap,
      ),
      raiSettings: pulumi.decodeOptionalObjectInput(
        map['raiSettings'],
        TemplateFilterConfigRaiSettings.fromMap,
      ),
      sdpSettings: pulumi.decodeOptionalObjectInput(
        map['sdpSettings'],
        TemplateFilterConfigSdpSettings.fromMap,
      ),
    );
  }
}
