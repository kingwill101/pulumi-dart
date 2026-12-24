// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agentregistry_get_registry_get_registry_args_doc}
/// Arguments for getRegistry.
/// {@endtemplate}
/// {@macro pulumi_agentregistry_get_registry_get_registry_args_doc}
class const GetRegistryArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the registry to retrieve. Accepts a registry ID or ARN.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'registryId': registryId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeInput(map['registryId'], pulumi.decodeString),
    );
  }
}
