import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_stack_hcifabric_model_custom_properties_response.dart';
import 'health_error_model_response.dart';
import 'hyper_vmigrate_fabric_model_custom_properties_response.dart';
import 'vmware_migrate_fabric_model_custom_properties_response.dart';

/// Fabric model properties.
class const FabricModelPropertiesResponse({
  /// Fabric model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the fabric health.
  required final pulumi.Input<String> health,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,

  /// Gets or sets the provisioning state of the fabric.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the service endpoint.
  required final pulumi.Input<String> serviceEndpoint,

  /// Gets or sets the service resource Id.
  required final pulumi.Input<String> serviceResourceId,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<FabricModelPropertiesResponseCustomPropertiesUnion>
  get customPropertiesValue => pulumi
      .decodeUnionInput<FabricModelPropertiesResponseCustomPropertiesUnion>(
        customProperties,
        FabricModelPropertiesResponseCustomPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'health': health,
      'healthErrors':
          pulumi.Input.mapInputValue<
            List<HealthErrorModelResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorModelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'serviceEndpoint': serviceEndpoint,
      'serviceResourceId': serviceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorModelResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class FabricModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FabricModelPropertiesResponseCustomPropertiesUnion item => item,
    AzStackHCIFabricModelCustomPropertiesResponse item =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsAzStackHCIFabricModelCustomPropertiesResponse(
        item,
      ),
    HyperVMigrateFabricModelCustomPropertiesResponse item =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsHyperVMigrateFabricModelCustomPropertiesResponse(
        item,
      ),
    VMwareMigrateFabricModelCustomPropertiesResponse item =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsVMwareMigrateFabricModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FabricModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FabricModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AzStackHCI' =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsAzStackHCIFabricModelCustomPropertiesResponse(
        AzStackHCIFabricModelCustomPropertiesResponse.fromMap(map),
      ),
    'HyperVMigrate' =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsHyperVMigrateFabricModelCustomPropertiesResponse(
        HyperVMigrateFabricModelCustomPropertiesResponse.fromMap(map),
      ),
    'VMwareMigrate' =>
      FabricModelPropertiesResponseCustomPropertiesUnionAsVMwareMigrateFabricModelCustomPropertiesResponse(
        VMwareMigrateFabricModelCustomPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FabricModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const FabricModelPropertiesResponseCustomPropertiesUnionAsAzStackHCIFabricModelCustomPropertiesResponse(
  final AzStackHCIFabricModelCustomPropertiesResponse value,
) extends FabricModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AzStackHCI',
    ...value.toMap(),
  };
}

final class const FabricModelPropertiesResponseCustomPropertiesUnionAsHyperVMigrateFabricModelCustomPropertiesResponse(
  final HyperVMigrateFabricModelCustomPropertiesResponse value,
) extends FabricModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVMigrate',
    ...value.toMap(),
  };
}

final class const FabricModelPropertiesResponseCustomPropertiesUnionAsVMwareMigrateFabricModelCustomPropertiesResponse(
  final VMwareMigrateFabricModelCustomPropertiesResponse value,
) extends FabricModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareMigrate',
    ...value.toMap(),
  };
}
