// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_container_registries_container_registries_args_doc}
/// The set of arguments for ContainerRegistries.
/// {@endtemplate}
/// {@macro pulumi_index_container_registries_container_registries_args_doc}
class const ContainerRegistriesArgs({
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? region,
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
