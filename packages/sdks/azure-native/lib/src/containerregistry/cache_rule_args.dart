// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_cache_rule_args_doc}
/// The set of arguments for CacheRule.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_cache_rule_args_doc}
class const CacheRuleArgs({
  /// The name of the cache rule.
  final pulumi.Input<String?>? cacheRuleName,

  /// The ARM resource ID of the credential store which is associated with the cache rule.
  final pulumi.Input<String?>? credentialSetResourceId,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Source repository pulled from upstream.
  final pulumi.Input<String?>? sourceRepository,

  /// Target repository specified in docker pull command.
  /// Eg: docker pull myregistry.azurecr.io/{targetRepository}:{tag}
  final pulumi.Input<String?>? targetRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheRuleName': ?cacheRuleName,
      'credentialSetResourceId': ?credentialSetResourceId,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'sourceRepository': ?sourceRepository,
      'targetRepository': ?targetRepository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheRuleName: pulumi.decodeOptionalInput(
        map['cacheRuleName'],
        pulumi.decodeString,
      ),
      credentialSetResourceId: pulumi.decodeOptionalInput(
        map['credentialSetResourceId'],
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
      sourceRepository: pulumi.decodeOptionalInput(
        map['sourceRepository'],
        pulumi.decodeString,
      ),
      targetRepository: pulumi.decodeOptionalInput(
        map['targetRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
