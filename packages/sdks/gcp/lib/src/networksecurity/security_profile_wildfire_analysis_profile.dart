// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_wildfire_analysis_profile_wildfire_inline_cloud_analysis_rule.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_inline_ml_override.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_inline_ml_setting.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_override.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_submission_rule.dart';
import 'security_profile_wildfire_analysis_profile_wildfire_threat_override.dart';

class const SecurityProfileWildfireAnalysisProfile({
  /// The configuration for inline cloud analysis of files.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRule>?
  >?
  wildfireInlineCloudAnalysisRules,

  /// Defines what action to take for WildFire inline ML threats per protocol.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityProfileWildfireAnalysisProfileWildfireInlineMlOverride>?
  >?
  wildfireInlineMlOverrides,

  /// WildFire inline Machine Learning setting for the Security Profile.
  /// Structure is documented below.
  final pulumi.Input<
    SecurityProfileWildfireAnalysisProfileWildfireInlineMlSetting?
  >?
  wildfireInlineMlSetting,

  /// Defines what action to take for WildFire threats per protocol.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityProfileWildfireAnalysisProfileWildfireOverride>?
  >?
  wildfireOverrides,

  /// Whether to hold the transfer of a file while the WildFire real-time signature cloud performs a signature lookup. Default value is false.
  final pulumi.Input<bool?>? wildfireRealtimeLookup,

  /// The configuration for file submission to WildFire in cloud.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityProfileWildfireAnalysisProfileWildfireSubmissionRule>?
  >?
  wildfireSubmissionRules,

  /// The configuration for overriding threats actions by threat id match.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityProfileWildfireAnalysisProfileWildfireThreatOverride>?
  >?
  wildfireThreatOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wildfireInlineCloudAnalysisRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRule
            >,
            List<Map<String, dynamic>>
          >(
            wildfireInlineCloudAnalysisRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wildfireInlineMlOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityProfileWildfireAnalysisProfileWildfireInlineMlOverride
            >,
            List<Map<String, dynamic>>
          >(
            wildfireInlineMlOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireInlineMlOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wildfireInlineMlSetting':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileWildfireAnalysisProfileWildfireInlineMlSetting,
            Map<String, dynamic>
          >(wildfireInlineMlSetting, (value) => value.toMap()),
      'wildfireOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityProfileWildfireAnalysisProfileWildfireOverride>,
            List<Map<String, dynamic>>
          >(
            wildfireOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wildfireRealtimeLookup': ?wildfireRealtimeLookup,
      'wildfireSubmissionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityProfileWildfireAnalysisProfileWildfireSubmissionRule>,
            List<Map<String, dynamic>>
          >(
            wildfireSubmissionRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireSubmissionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wildfireThreatOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityProfileWildfireAnalysisProfileWildfireThreatOverride>,
            List<Map<String, dynamic>>
          >(
            wildfireThreatOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileWildfireAnalysisProfileWildfireThreatOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wildfireInlineCloudAnalysisRules: pulumi.decodeOptionalInput(
        map['wildfireInlineCloudAnalysisRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRule
              .fromMap,
        ),
      ),
      wildfireInlineMlOverrides: pulumi.decodeOptionalInput(
        map['wildfireInlineMlOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireInlineMlOverride
              .fromMap,
        ),
      ),
      wildfireInlineMlSetting: pulumi.decodeOptionalObjectInput(
        map['wildfireInlineMlSetting'],
        SecurityProfileWildfireAnalysisProfileWildfireInlineMlSetting.fromMap,
      ),
      wildfireOverrides: pulumi.decodeOptionalInput(
        map['wildfireOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireOverride.fromMap,
        ),
      ),
      wildfireRealtimeLookup: pulumi.decodeOptionalInput(
        map['wildfireRealtimeLookup'],
        pulumi.decodeBool,
      ),
      wildfireSubmissionRules: pulumi.decodeOptionalInput(
        map['wildfireSubmissionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireSubmissionRule.fromMap,
        ),
      ),
      wildfireThreatOverrides: pulumi.decodeOptionalInput(
        map['wildfireThreatOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileWildfireAnalysisProfileWildfireThreatOverride.fromMap,
        ),
      ),
    );
  }
}
