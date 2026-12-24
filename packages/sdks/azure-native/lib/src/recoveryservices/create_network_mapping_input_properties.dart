import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_to_azure_create_network_mapping_input.dart';
import 'vmm_to_azure_create_network_mapping_input.dart';
import 'vmm_to_vmm_create_network_mapping_input.dart';

/// Common input details for network mapping operation.
class const CreateNetworkMappingInputProperties({
  /// Fabric specific input properties.
  final pulumi.Input<dynamic>? fabricSpecificDetails,

  /// Recovery fabric Name.
  final pulumi.Input<String?>? recoveryFabricName,

  /// Recovery network Id.
  required final pulumi.Input<String> recoveryNetworkId,
}) {
  /// Typed view of [fabricSpecificDetails].
  pulumi.Output<CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion?>?
  get fabricSpecificDetailsValue => switch (fabricSpecificDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricSpecificDetails': ?fabricSpecificDetails,
      'recoveryFabricName': ?recoveryFabricName,
      'recoveryNetworkId': recoveryNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricSpecificDetails: pulumi.decodeOptionalInput(
        map['fabricSpecificDetails'],
        (value) => value,
      ),
      recoveryFabricName: pulumi.decodeOptionalInput(
        map['recoveryFabricName'],
        pulumi.decodeString,
      ),
      recoveryNetworkId: pulumi.decodeInput(
        map['recoveryNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion item => item,
    AzureToAzureCreateNetworkMappingInput item =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsAzureToAzureCreateNetworkMappingInput(
        item,
      ),
    VmmToAzureCreateNetworkMappingInput item =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToAzureCreateNetworkMappingInput(
        item,
      ),
    VmmToVmmCreateNetworkMappingInput item =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToVmmCreateNetworkMappingInput(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AzureToAzure' =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsAzureToAzureCreateNetworkMappingInput(
        AzureToAzureCreateNetworkMappingInput.fromMap(map),
      ),
    'VmmToAzure' =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToAzureCreateNetworkMappingInput(
        VmmToAzureCreateNetworkMappingInput.fromMap(map),
      ),
    'VmmToVmm' =>
      CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToVmmCreateNetworkMappingInput(
        VmmToVmmCreateNetworkMappingInput.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion discriminator',
    ),
  };
}

final class const CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsAzureToAzureCreateNetworkMappingInput(
  final AzureToAzureCreateNetworkMappingInput value,
) extends CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AzureToAzure',
    ...value.toMap(),
  };
}

final class const CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToAzureCreateNetworkMappingInput(
  final VmmToAzureCreateNetworkMappingInput value,
) extends CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VmmToAzure',
    ...value.toMap(),
  };
}

final class const CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnionAsVmmToVmmCreateNetworkMappingInput(
  final VmmToVmmCreateNetworkMappingInput value,
) extends CreateNetworkMappingInputPropertiesFabricSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VmmToVmm',
    ...value.toMap(),
  };
}
