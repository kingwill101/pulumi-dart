// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_cache_key_custom_key.dart';

class const RulesetRuleActionParametersCacheKey({
  /// Whether to separate cached content based on the visitor's device type.
  final pulumi.Input<bool?>? cacheByDeviceType,

  /// Whether to protect from web cache deception attacks, while allowing static assets to be cached.
  final pulumi.Input<bool?>? cacheDeceptionArmor,

  /// Which components of the request are included or excluded from the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKey?>? customKey,

  /// Whether to treat requests with the same query parameters the same, regardless of the order those query parameters are in.
  final pulumi.Input<bool?>? ignoreQueryStringsOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheByDeviceType': ?cacheByDeviceType,
      'cacheDeceptionArmor': ?cacheDeceptionArmor,
      'customKey':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKey,
            Map<String, dynamic>
          >(customKey, (value) => value.toMap()),
      'ignoreQueryStringsOrder': ?ignoreQueryStringsOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheByDeviceType: pulumi.decodeOptionalInput(
        map['cacheByDeviceType'],
        pulumi.decodeBool,
      ),
      cacheDeceptionArmor: pulumi.decodeOptionalInput(
        map['cacheDeceptionArmor'],
        pulumi.decodeBool,
      ),
      customKey: pulumi.decodeOptionalObjectInput(
        map['customKey'],
        RulesetRuleActionParametersCacheKeyCustomKey.fromMap,
      ),
      ignoreQueryStringsOrder: pulumi.decodeOptionalInput(
        map['ignoreQueryStringsOrder'],
        pulumi.decodeBool,
      ),
    );
  }
}
