// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_cache_rule_args_doc}
/// Arguments for getCacheRule.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_cache_rule_args_doc}
class const GetCacheRuleArgs({
  /// The name of the cache rule.
  required final pulumi.Input<String> cacheRuleName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheRuleName': cacheRuleName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheRuleName: pulumi.decodeInput(
        map['cacheRuleName'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
