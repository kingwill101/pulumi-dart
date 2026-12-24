// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_rule_based_matching_attribute_types_selector.dart';
import 'domain_rule_based_matching_conflict_resolution.dart';
import 'domain_rule_based_matching_exporting_config.dart';
import 'domain_rule_based_matching_matching_rule.dart';

class const DomainRuleBasedMatching({
  /// A block that configures information about the `AttributeTypesSelector` where the rule-based identity resolution uses to match profiles. Documented below.
  final pulumi.Input<DomainRuleBasedMatchingAttributeTypesSelector?>?
  attributeTypesSelector,

  /// A block that specifies how the auto-merging process should resolve conflicts between different profiles. Documented below.
  final pulumi.Input<DomainRuleBasedMatchingConflictResolution?>?
  conflictResolution,

  /// The flag that enables the rule-based matching process of duplicate profiles.
  required final pulumi.Input<bool> enabled,

  /// A block that specifies the configuration for exporting Identity Resolution results. Documented below.
  final pulumi.Input<DomainRuleBasedMatchingExportingConfig?>? exportingConfig,

  /// A block that configures how the rule-based matching process should match profiles. You can have up to 15 `rule` in the `natchingRules`. Documented below.
  final pulumi.Input<List<DomainRuleBasedMatchingMatchingRule>?>? matchingRules,

  /// Indicates the maximum allowed rule level for matching.
  final pulumi.Input<int?>? maxAllowedRuleLevelForMatching,

  /// Indicates the maximum allowed rule level for merging.
  final pulumi.Input<int?>? maxAllowedRuleLevelForMerging,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeTypesSelector':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRuleBasedMatchingAttributeTypesSelector,
            Map<String, dynamic>
          >(attributeTypesSelector, (value) => value.toMap()),
      'conflictResolution':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRuleBasedMatchingConflictResolution,
            Map<String, dynamic>
          >(conflictResolution, (value) => value.toMap()),
      'enabled': enabled,
      'exportingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRuleBasedMatchingExportingConfig,
            Map<String, dynamic>
          >(exportingConfig, (value) => value.toMap()),
      'matchingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainRuleBasedMatchingMatchingRule>,
            List<Map<String, dynamic>>
          >(
            matchingRules,
            (value) =>
                pulumi.Input.encodeList<
                  DomainRuleBasedMatchingMatchingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxAllowedRuleLevelForMatching': ?maxAllowedRuleLevelForMatching,
      'maxAllowedRuleLevelForMerging': ?maxAllowedRuleLevelForMerging,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeTypesSelector: pulumi.decodeOptionalObjectInput(
        map['attributeTypesSelector'],
        DomainRuleBasedMatchingAttributeTypesSelector.fromMap,
      ),
      conflictResolution: pulumi.decodeOptionalObjectInput(
        map['conflictResolution'],
        DomainRuleBasedMatchingConflictResolution.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exportingConfig: pulumi.decodeOptionalObjectInput(
        map['exportingConfig'],
        DomainRuleBasedMatchingExportingConfig.fromMap,
      ),
      matchingRules: pulumi.decodeOptionalInput(
        map['matchingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainRuleBasedMatchingMatchingRule.fromMap,
        ),
      ),
      maxAllowedRuleLevelForMatching: pulumi.decodeOptionalInput(
        map['maxAllowedRuleLevelForMatching'],
        pulumi.decodeInt,
      ),
      maxAllowedRuleLevelForMerging: pulumi.decodeOptionalInput(
        map['maxAllowedRuleLevelForMerging'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
