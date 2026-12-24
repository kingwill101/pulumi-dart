import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vto_az_stack_hcireplication_extension_model_custom_properties_response.dart';
import 'vmware_to_az_stack_hcireplication_extension_model_custom_properties_response.dart';

/// Replication extension model properties.
class const ReplicationExtensionModelPropertiesResponse({
  /// Replication extension model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the provisioning state of the replication extension.
  required final pulumi.Input<String> provisioningState,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<
    ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion
  >
  get customPropertiesValue =>
      pulumi.decodeUnionInput<
        ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion
      >(
        customProperties,
        ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion
            .fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion item =>
      item,
    HyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse item =>
      ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
        item,
      ),
    VMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse item =>
      ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
        HyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse.fromMap(
          map,
        ),
      ),
    'VMwareToAzStackHCI' =>
      ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
        VMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
  final HyperVToAzStackHCIReplicationExtensionModelCustomPropertiesResponse
  value,
) extends ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const ReplicationExtensionModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse(
  final VMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse
  value,
) extends ReplicationExtensionModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
