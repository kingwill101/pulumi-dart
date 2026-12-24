// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_custom_info_type_response.dart';
import 'google_privacy_dlp_v2_finding_limits_response.dart';
import 'google_privacy_dlp_v2_info_type_likelihood_response.dart';
import 'google_privacy_dlp_v2_info_type_response.dart';
import 'google_privacy_dlp_v2_inspection_rule_set_response.dart';

/// Configuration description of the scanning process. When used with redactContent only info_types and min_likelihood are currently used.
class const GooglePrivacyDlpV2InspectConfigResponse({
  /// Deprecated and unused.
  required final pulumi.Input<List<String>> contentOptions,

  /// CustomInfoTypes provided by the user. See https://cloud.google.com/dlp/docs/creating-custom-infotypes to learn more.
  required final pulumi.Input<List<GooglePrivacyDlpV2CustomInfoTypeResponse>>
  customInfoTypes,

  /// When true, excludes type information of the findings. This is not used for data profiling.
  required final pulumi.Input<bool> excludeInfoTypes,

  /// When true, a contextual quote from the data that triggered a finding is included in the response; see Finding.quote. This is not used for data profiling.
  required final pulumi.Input<bool> includeQuote,

  /// Restricts what info_types to look for. The values must correspond to InfoType values returned by ListInfoTypes or listed at https://cloud.google.com/dlp/docs/infotypes-reference. When no InfoTypes or CustomInfoTypes are specified in a request, the system may automatically choose a default list of detectors to run, which may change over time. If you need precise control and predictability as to what detectors are run you should specify specific InfoTypes listed in the reference, otherwise a default list will be used, which may change over time.
  required final pulumi.Input<List<GooglePrivacyDlpV2InfoTypeResponse>>
  infoTypes,

  /// Configuration to control the number of findings returned. This is not used for data profiling. When redacting sensitive data from images, finding limits don't apply. They can cause unexpected or inconsistent results, where only some data is redacted. Don't include finding limits in RedactImage requests. Otherwise, Cloud DLP returns an error. When set within an InspectJobConfig, the specified maximum values aren't hard limits. If an inspection job reaches these limits, the job ends gradually, not abruptly. Therefore, the actual number of findings that Cloud DLP returns can be multiple times higher than these maximum values.
  required final pulumi.Input<GooglePrivacyDlpV2FindingLimitsResponse> limits,

  /// Only returns findings equal to or above this threshold. The default is POSSIBLE. In general, the highest likelihood setting yields the fewest findings in results and the lowest chance of a false positive. For more information, see [Match likelihood](https://cloud.google.com/dlp/docs/likelihood).
  required final pulumi.Input<String> minLikelihood,

  /// Minimum likelihood per infotype. For each infotype, a user can specify a minimum likelihood. The system only returns a finding if its likelihood is above this threshold. If this field is not set, the system uses the InspectConfig min_likelihood.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2InfoTypeLikelihoodResponse>
  >
  minLikelihoodPerInfoType,

  /// Set of rules to apply to the findings for this InspectConfig. Exclusion rules, contained in the set are executed in the end, other rules are executed in the order they are specified for each info type.
  required final pulumi.Input<List<GooglePrivacyDlpV2InspectionRuleSetResponse>>
  ruleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentOptions': contentOptions,
      'customInfoTypes':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2CustomInfoTypeResponse>,
            List<Map<String, dynamic>>
          >(
            customInfoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2CustomInfoTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': excludeInfoTypes,
      'includeQuote': includeQuote,
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoTypeResponse>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FindingLimitsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'minLikelihood': minLikelihood,
      'minLikelihoodPerInfoType':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoTypeLikelihoodResponse>,
            List<Map<String, dynamic>>
          >(
            minLikelihoodPerInfoType,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoTypeLikelihoodResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSet':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InspectionRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            ruleSet,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InspectionRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentOptions: pulumi.decodeInput(
        map['contentOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customInfoTypes: pulumi.decodeInput(
        map['customInfoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2CustomInfoTypeResponse.fromMap,
        ),
      ),
      excludeInfoTypes: pulumi.decodeInput(
        map['excludeInfoTypes'],
        pulumi.decodeBool,
      ),
      includeQuote: pulumi.decodeInput(map['includeQuote'], pulumi.decodeBool),
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2InfoTypeResponse.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GooglePrivacyDlpV2FindingLimitsResponse.fromMap,
      ),
      minLikelihood: pulumi.decodeInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
      minLikelihoodPerInfoType: pulumi.decodeInput(
        map['minLikelihoodPerInfoType'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2InfoTypeLikelihoodResponse.fromMap,
        ),
      ),
      ruleSet: pulumi.decodeInput(
        map['ruleSet'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2InspectionRuleSetResponse.fromMap,
        ),
      ),
    );
  }
}
