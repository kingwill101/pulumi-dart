// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_dictionary.dart';
import 'google_privacy_dlp_v2_exclude_by_hotword.dart';
import 'google_privacy_dlp_v2_exclude_info_types.dart';
import 'google_privacy_dlp_v2_exclusion_rule_matching_type.dart';
import 'google_privacy_dlp_v2_regex.dart';

/// The rule that specifies conditions when findings of infoTypes specified in `InspectionRuleSet` are removed from results.
class const GooglePrivacyDlpV2ExclusionRule({
  /// Dictionary which defines the rule.
  final pulumi.Input<GooglePrivacyDlpV2Dictionary?>? dictionary,

  /// Drop if the hotword rule is contained in the proximate context. For tabular data, the context includes the column name.
  final pulumi.Input<GooglePrivacyDlpV2ExcludeByHotword?>? excludeByHotword,

  /// Set of infoTypes for which findings would affect this rule.
  final pulumi.Input<GooglePrivacyDlpV2ExcludeInfoTypes?>? excludeInfoTypes,

  /// How the rule is applied, see MatchingType documentation for details.
  final pulumi.Input<GooglePrivacyDlpV2ExclusionRuleMatchingType?>?
  matchingType,

  /// Regular expression which defines the rule.
  final pulumi.Input<GooglePrivacyDlpV2Regex?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dictionary':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Dictionary,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'excludeByHotword':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ExcludeByHotword,
            Map<String, dynamic>
          >(excludeByHotword, (value) => value.toMap()),
      'excludeInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ExcludeInfoTypes,
            Map<String, dynamic>
          >(excludeInfoTypes, (value) => value.toMap()),
      'matchingType':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ExclusionRuleMatchingType,
            String
          >(matchingType, (value) => value.wireValue),
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Regex,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dictionary: pulumi.decodeOptionalObjectInput(
        map['dictionary'],
        GooglePrivacyDlpV2Dictionary.fromMap,
      ),
      excludeByHotword: pulumi.decodeOptionalObjectInput(
        map['excludeByHotword'],
        GooglePrivacyDlpV2ExcludeByHotword.fromMap,
      ),
      excludeInfoTypes: pulumi.decodeOptionalObjectInput(
        map['excludeInfoTypes'],
        GooglePrivacyDlpV2ExcludeInfoTypes.fromMap,
      ),
      matchingType: pulumi.decodeEnumOptionalInput(
        map['matchingType'],
        GooglePrivacyDlpV2ExclusionRuleMatchingType.fromValue,
      ),
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        GooglePrivacyDlpV2Regex.fromMap,
      ),
    );
  }
}
