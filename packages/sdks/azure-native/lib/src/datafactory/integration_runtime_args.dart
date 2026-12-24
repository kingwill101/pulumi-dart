import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_integration_runtime.dart';
import 'self_hosted_integration_runtime.dart';

/// {@template pulumi_datafactory_integration_runtime_args_doc}
/// The set of arguments for IntegrationRuntime.
/// {@endtemplate}
/// {@macro pulumi_datafactory_integration_runtime_args_doc}
class const IntegrationRuntimeArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The integration runtime name.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// Integration runtime properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<IntegrationRuntimeArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<IntegrationRuntimeArgsPropertiesUnion>(
        properties,
        IntegrationRuntimeArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'integrationRuntimeName': ?integrationRuntimeName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class IntegrationRuntimeArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IntegrationRuntimeArgsPropertiesUnion item => item,
    ManagedIntegrationRuntime item =>
      IntegrationRuntimeArgsPropertiesUnionAsManagedIntegrationRuntime(item),
    SelfHostedIntegrationRuntime item =>
      IntegrationRuntimeArgsPropertiesUnionAsSelfHostedIntegrationRuntime(item),
    Map map => pulumi.decodeObject(
      map,
      IntegrationRuntimeArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IntegrationRuntimeArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Managed' =>
      IntegrationRuntimeArgsPropertiesUnionAsManagedIntegrationRuntime(
        ManagedIntegrationRuntime.fromMap(map),
      ),
    'SelfHosted' =>
      IntegrationRuntimeArgsPropertiesUnionAsSelfHostedIntegrationRuntime(
        SelfHostedIntegrationRuntime.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IntegrationRuntimeArgsPropertiesUnion discriminator',
    ),
  };
}

final class const IntegrationRuntimeArgsPropertiesUnionAsManagedIntegrationRuntime(
  final ManagedIntegrationRuntime value,
) extends IntegrationRuntimeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Managed', ...value.toMap()};
}

final class const IntegrationRuntimeArgsPropertiesUnionAsSelfHostedIntegrationRuntime(
  final SelfHostedIntegrationRuntime value,
) extends IntegrationRuntimeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SelfHosted', ...value.toMap()};
}
