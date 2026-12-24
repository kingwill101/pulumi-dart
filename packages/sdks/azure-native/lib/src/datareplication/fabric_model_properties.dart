import 'package:pulumi/pulumi.dart' as pulumi;

import 'az_stack_hcifabric_model_custom_properties.dart';
import 'hyper_vmigrate_fabric_model_custom_properties.dart';
import 'vmware_migrate_fabric_model_custom_properties.dart';

/// Fabric model properties.
class const FabricModelProperties({
  /// Fabric model custom properties.
  required final pulumi.Input<dynamic> customProperties,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<FabricModelPropertiesCustomPropertiesUnion>
  get customPropertiesValue =>
      pulumi.decodeUnionInput<FabricModelPropertiesCustomPropertiesUnion>(
        customProperties,
        FabricModelPropertiesCustomPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customProperties': customProperties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class FabricModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FabricModelPropertiesCustomPropertiesUnion item => item,
    AzStackHCIFabricModelCustomProperties item =>
      FabricModelPropertiesCustomPropertiesUnionAsAzStackHCIFabricModelCustomProperties(
        item,
      ),
    HyperVMigrateFabricModelCustomProperties item =>
      FabricModelPropertiesCustomPropertiesUnionAsHyperVMigrateFabricModelCustomProperties(
        item,
      ),
    VMwareMigrateFabricModelCustomProperties item =>
      FabricModelPropertiesCustomPropertiesUnionAsVMwareMigrateFabricModelCustomProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FabricModelPropertiesCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FabricModelPropertiesCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AzStackHCI' =>
      FabricModelPropertiesCustomPropertiesUnionAsAzStackHCIFabricModelCustomProperties(
        AzStackHCIFabricModelCustomProperties.fromMap(map),
      ),
    'HyperVMigrate' =>
      FabricModelPropertiesCustomPropertiesUnionAsHyperVMigrateFabricModelCustomProperties(
        HyperVMigrateFabricModelCustomProperties.fromMap(map),
      ),
    'VMwareMigrate' =>
      FabricModelPropertiesCustomPropertiesUnionAsVMwareMigrateFabricModelCustomProperties(
        VMwareMigrateFabricModelCustomProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FabricModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const FabricModelPropertiesCustomPropertiesUnionAsAzStackHCIFabricModelCustomProperties(
  final AzStackHCIFabricModelCustomProperties value,
) extends FabricModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AzStackHCI',
    ...value.toMap(),
  };
}

final class const FabricModelPropertiesCustomPropertiesUnionAsHyperVMigrateFabricModelCustomProperties(
  final HyperVMigrateFabricModelCustomProperties value,
) extends FabricModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVMigrate',
    ...value.toMap(),
  };
}

final class const FabricModelPropertiesCustomPropertiesUnionAsVMwareMigrateFabricModelCustomProperties(
  final VMwareMigrateFabricModelCustomProperties value,
) extends FabricModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareMigrate',
    ...value.toMap(),
  };
}
