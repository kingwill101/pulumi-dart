// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_registry_cache_rule_get_registry_cache_rule_args_doc}
/// Arguments for getRegistryCacheRule.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_registry_cache_rule_get_registry_cache_rule_args_doc}
class const GetRegistryCacheRuleArgs({
  /// The ID of the container registry where the cache rule should apply. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerRegistryId,

  /// Specifies the name of the Container Registry Cache Rule. Only Alphanumeric characters allowed. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryId': containerRegistryId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryId: pulumi.decodeInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
