// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_dictionary_response.dart';
import 'google_privacy_dlp_v2_exclude_by_hotword_response.dart';
import 'google_privacy_dlp_v2_exclude_info_types_response.dart';
import 'google_privacy_dlp_v2_regex_response.dart';

/// The rule that specifies conditions when findings of infoTypes specified in `InspectionRuleSet` are removed from results.
class const GooglePrivacyDlpV2ExclusionRuleResponse({
  /// Dictionary which defines the rule.
  required final pulumi.Input<GooglePrivacyDlpV2DictionaryResponse> dictionary,

  /// Drop if the hotword rule is contained in the proximate context. For tabular data, the context includes the column name.
  required final pulumi.Input<GooglePrivacyDlpV2ExcludeByHotwordResponse>
  excludeByHotword,

  /// Set of infoTypes for which findings would affect this rule.
  required final pulumi.Input<GooglePrivacyDlpV2ExcludeInfoTypesResponse>
  excludeInfoTypes,

  /// How the rule is applied, see MatchingType documentation for details.
  required final pulumi.Input<String> matchingType,

  /// Regular expression which defines the rule.
  required final pulumi.Input<GooglePrivacyDlpV2RegexResponse> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dictionary':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DictionaryResponse,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'excludeByHotword':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ExcludeByHotwordResponse,
            Map<String, dynamic>
          >(excludeByHotword, (value) => value.toMap()),
      'excludeInfoTypes':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ExcludeInfoTypesResponse,
            Map<String, dynamic>
          >(excludeInfoTypes, (value) => value.toMap()),
      'matchingType': matchingType,
      'regex':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RegexResponse,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dictionary: pulumi.decodeObjectInput(
        map['dictionary'],
        GooglePrivacyDlpV2DictionaryResponse.fromMap,
      ),
      excludeByHotword: pulumi.decodeObjectInput(
        map['excludeByHotword'],
        GooglePrivacyDlpV2ExcludeByHotwordResponse.fromMap,
      ),
      excludeInfoTypes: pulumi.decodeObjectInput(
        map['excludeInfoTypes'],
        GooglePrivacyDlpV2ExcludeInfoTypesResponse.fromMap,
      ),
      matchingType: pulumi.decodeInput(
        map['matchingType'],
        pulumi.decodeString,
      ),
      regex: pulumi.decodeObjectInput(
        map['regex'],
        GooglePrivacyDlpV2RegexResponse.fromMap,
      ),
    );
  }
}
