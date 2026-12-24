// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_cache_key_custom_key.dart';

class const GetRulesetRuleActionParametersCacheKey({
  /// Whether to separate cached content based on the visitor's device type.
  required final pulumi.Input<bool> cacheByDeviceType,

  /// Whether to protect from web cache deception attacks, while allowing static assets to be cached.
  required final pulumi.Input<bool> cacheDeceptionArmor,

  /// Which components of the request are included or excluded from the cache key.
  required final pulumi.Input<GetRulesetRuleActionParametersCacheKeyCustomKey>
  customKey,

  /// Whether to treat requests with the same query parameters the same, regardless of the order those query parameters are in.
  required final pulumi.Input<bool> ignoreQueryStringsOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheByDeviceType': cacheByDeviceType,
      'cacheDeceptionArmor': cacheDeceptionArmor,
      'customKey':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKey,
            Map<String, dynamic>
          >(customKey, (value) => value.toMap()),
      'ignoreQueryStringsOrder': ignoreQueryStringsOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheByDeviceType: pulumi.decodeInput(
        map['cacheByDeviceType'],
        pulumi.decodeBool,
      ),
      cacheDeceptionArmor: pulumi.decodeInput(
        map['cacheDeceptionArmor'],
        pulumi.decodeBool,
      ),
      customKey: pulumi.decodeObjectInput(
        map['customKey'],
        GetRulesetRuleActionParametersCacheKeyCustomKey.fromMap,
      ),
      ignoreQueryStringsOrder: pulumi.decodeInput(
        map['ignoreQueryStringsOrder'],
        pulumi.decodeBool,
      ),
    );
  }
}
