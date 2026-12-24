// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_container_registry_container_registry_args_doc}
/// The set of arguments for ContainerRegistry.
/// {@endtemplate}
/// {@macro pulumi_index_container_registry_container_registry_args_doc}
class const ContainerRegistryArgs({
  /// The name of the container_registry
  final pulumi.Input<String?>? name,

  /// The slug identifier of for region where registry data will be stored. When not provided, a region will be selected automatically.
  final pulumi.Input<String?>? region,

  /// The slug identifier for the subscription tier to use (`starter`, `basic`, or `professional`)
  required final pulumi.Input<String> subscriptionTierSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'subscriptionTierSlug': subscriptionTierSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subscriptionTierSlug: pulumi.decodeInput(
        map['subscriptionTierSlug'],
        pulumi.decodeString,
      ),
    );
  }
}
