// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_detection_rule_response.dart';
import 'google_privacy_dlp_v2_dictionary_response.dart';
import 'google_privacy_dlp_v2_info_type_response.dart';
import 'google_privacy_dlp_v2_regex_response.dart';
import 'google_privacy_dlp_v2_sensitivity_score_response.dart';
import 'google_privacy_dlp_v2_stored_type_response.dart';

/// Custom information type provided by the user. Used to find domain-specific sensitive information configurable to the data in question.
class const GooglePrivacyDlpV2CustomInfoTypeResponse({
  /// Set of detection rules to apply to all findings of this CustomInfoType. Rules are applied in order that they are specified. Not supported for the `surrogate_type` CustomInfoType.
  required final pulumi.Input<List<GooglePrivacyDlpV2DetectionRuleResponse>>
  detectionRules,

  /// A list of phrases to detect as a CustomInfoType.
  required final pulumi.Input<GooglePrivacyDlpV2DictionaryResponse> dictionary,

  /// If set to EXCLUSION_TYPE_EXCLUDE this infoType will not cause a finding to be returned. It still can be used for rules matching.
  required final pulumi.Input<String> exclusionType,

  /// CustomInfoType can either be a new infoType, or an extension of built-in infoType, when the name matches one of existing infoTypes and that infoType is specified in `InspectContent.info_types` field. Specifying the latter adds findings to the one detected by the system. If built-in info type is not specified in `InspectContent.info_types` list then the name is treated as a custom info type.
  required final pulumi.Input<GooglePrivacyDlpV2InfoTypeResponse> infoType,

  /// Likelihood to return for this CustomInfoType. This base value can be altered by a detection rule if the finding meets the criteria specified by the rule. Defaults to `VERY_LIKELY` if not specified.
  required final pulumi.Input<String> likelihood,

  /// Regular expression based CustomInfoType.
  required final pulumi.Input<GooglePrivacyDlpV2RegexResponse> regex,

  /// Sensitivity for this CustomInfoType. If this CustomInfoType extends an existing InfoType, the sensitivity here will take precedence over that of the original InfoType. If unset for a CustomInfoType, it will default to HIGH. This only applies to data profiling.
  required final pulumi.Input<GooglePrivacyDlpV2SensitivityScoreResponse>
  sensitivityScore,

  /// Load an existing `StoredInfoType` resource for use in `InspectDataSource`. Not currently supported in `InspectContent`.
  required final pulumi.Input<GooglePrivacyDlpV2StoredTypeResponse> storedType,

  /// Message for detecting output from deidentification transformations that support reversing.
  required final pulumi.Input<Map<String, dynamic>> surrogateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectionRules':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2DetectionRuleResponse>,
            List<Map<String, dynamic>>
          >(
            detectionRules,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DetectionRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dictionary':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DictionaryResponse,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'exclusionType': exclusionType,
      'infoType':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InfoTypeResponse,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
      'likelihood': likelihood,
      'regex':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RegexResponse,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'sensitivityScore':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2SensitivityScoreResponse,
            Map<String, dynamic>
          >(sensitivityScore, (value) => value.toMap()),
      'storedType':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2StoredTypeResponse,
            Map<String, dynamic>
          >(storedType, (value) => value.toMap()),
      'surrogateType': surrogateType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectionRules: pulumi.decodeInput(
        map['detectionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2DetectionRuleResponse.fromMap,
        ),
      ),
      dictionary: pulumi.decodeObjectInput(
        map['dictionary'],
        GooglePrivacyDlpV2DictionaryResponse.fromMap,
      ),
      exclusionType: pulumi.decodeInput(
        map['exclusionType'],
        pulumi.decodeString,
      ),
      infoType: pulumi.decodeObjectInput(
        map['infoType'],
        GooglePrivacyDlpV2InfoTypeResponse.fromMap,
      ),
      likelihood: pulumi.decodeInput(map['likelihood'], pulumi.decodeString),
      regex: pulumi.decodeObjectInput(
        map['regex'],
        GooglePrivacyDlpV2RegexResponse.fromMap,
      ),
      sensitivityScore: pulumi.decodeObjectInput(
        map['sensitivityScore'],
        GooglePrivacyDlpV2SensitivityScoreResponse.fromMap,
      ),
      storedType: pulumi.decodeObjectInput(
        map['storedType'],
        GooglePrivacyDlpV2StoredTypeResponse.fromMap,
      ),
      surrogateType: pulumi.decodeInput(
        map['surrogateType'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
