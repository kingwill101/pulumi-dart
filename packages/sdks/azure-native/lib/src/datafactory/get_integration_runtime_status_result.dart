import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_integration_runtime_status_response.dart';
import 'self_hosted_integration_runtime_status_response.dart';

/// Result data returned by getIntegrationRuntimeStatus.
class const GetIntegrationRuntimeStatusResult({
  /// The integration runtime name.
  final String? name,

  /// Integration runtime properties.
  final dynamic properties,
}) {
  /// Typed view of [properties].
  GetIntegrationRuntimeStatusResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetIntegrationRuntimeStatusResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'properties': ?properties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetIntegrationRuntimeStatusResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetIntegrationRuntimeStatusResultPropertiesUnion item => item,
    ManagedIntegrationRuntimeStatusResponse item =>
      GetIntegrationRuntimeStatusResultPropertiesUnionAsManagedIntegrationRuntimeStatusResponse(
        item,
      ),
    SelfHostedIntegrationRuntimeStatusResponse item =>
      GetIntegrationRuntimeStatusResultPropertiesUnionAsSelfHostedIntegrationRuntimeStatusResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetIntegrationRuntimeStatusResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetIntegrationRuntimeStatusResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Managed' =>
      GetIntegrationRuntimeStatusResultPropertiesUnionAsManagedIntegrationRuntimeStatusResponse(
        ManagedIntegrationRuntimeStatusResponse.fromMap(map),
      ),
    'SelfHosted' =>
      GetIntegrationRuntimeStatusResultPropertiesUnionAsSelfHostedIntegrationRuntimeStatusResponse(
        SelfHostedIntegrationRuntimeStatusResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetIntegrationRuntimeStatusResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetIntegrationRuntimeStatusResultPropertiesUnionAsManagedIntegrationRuntimeStatusResponse(
  final ManagedIntegrationRuntimeStatusResponse value,
) extends GetIntegrationRuntimeStatusResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Managed', ...value.toMap()};
}

final class const GetIntegrationRuntimeStatusResultPropertiesUnionAsSelfHostedIntegrationRuntimeStatusResponse(
  final SelfHostedIntegrationRuntimeStatusResponse value,
) extends GetIntegrationRuntimeStatusResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SelfHosted', ...value.toMap()};
}
