import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vto_az_stack_hcireplication_extension_model_custom_properties.dart';
import 'vmware_to_az_stack_hcireplication_extension_model_custom_properties.dart';

/// Replication extension model properties.
class const ReplicationExtensionModelProperties({
  /// Replication extension model custom properties.
  required final pulumi.Input<dynamic> customProperties,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<ReplicationExtensionModelPropertiesCustomPropertiesUnion>
  get customPropertiesValue =>
      pulumi.decodeUnionInput<
        ReplicationExtensionModelPropertiesCustomPropertiesUnion
      >(
        customProperties,
        ReplicationExtensionModelPropertiesCustomPropertiesUnion.fromValue,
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
sealed class ReplicationExtensionModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReplicationExtensionModelPropertiesCustomPropertiesUnion item => item,
    HyperVToAzStackHCIReplicationExtensionModelCustomProperties item =>
      ReplicationExtensionModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomProperties(
        item,
      ),
    VMwareToAzStackHCIReplicationExtensionModelCustomProperties item =>
      ReplicationExtensionModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ReplicationExtensionModelPropertiesCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReplicationExtensionModelPropertiesCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      ReplicationExtensionModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomProperties(
        HyperVToAzStackHCIReplicationExtensionModelCustomProperties.fromMap(
          map,
        ),
      ),
    'VMwareToAzStackHCI' =>
      ReplicationExtensionModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomProperties(
        VMwareToAzStackHCIReplicationExtensionModelCustomProperties.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ReplicationExtensionModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const ReplicationExtensionModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomProperties(
  final HyperVToAzStackHCIReplicationExtensionModelCustomProperties value,
) extends ReplicationExtensionModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const ReplicationExtensionModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomProperties(
  final VMwareToAzStackHCIReplicationExtensionModelCustomProperties value,
) extends ReplicationExtensionModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
