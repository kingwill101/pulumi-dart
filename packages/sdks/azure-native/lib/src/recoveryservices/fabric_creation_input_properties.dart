import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_fabric_creation_input.dart';
import 'in_mage_rcm_fabric_creation_input.dart';
import 'vmware_v2_fabric_creation_input.dart';

/// Properties of site details provided during the time of site creation.
class const FabricCreationInputProperties({
  /// Fabric provider specific creation input.
  final pulumi.Input<dynamic>? customDetails,
}) {
  /// Typed view of [customDetails].
  pulumi.Output<FabricCreationInputPropertiesCustomDetailsUnion?>?
  get customDetailsValue => switch (customDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<FabricCreationInputPropertiesCustomDetailsUnion?>(
        input,
        (value) => value == null
            ? null
            : FabricCreationInputPropertiesCustomDetailsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customDetails': ?customDetails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDetails: pulumi.decodeOptionalInput(
        map['customDetails'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class FabricCreationInputPropertiesCustomDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FabricCreationInputPropertiesCustomDetailsUnion item => item,
    AzureFabricCreationInput item =>
      FabricCreationInputPropertiesCustomDetailsUnionAsAzureFabricCreationInput(
        item,
      ),
    InMageRcmFabricCreationInput item =>
      FabricCreationInputPropertiesCustomDetailsUnionAsInMageRcmFabricCreationInput(
        item,
      ),
    VMwareV2FabricCreationInput item =>
      FabricCreationInputPropertiesCustomDetailsUnionAsVMwareV2FabricCreationInput(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FabricCreationInputPropertiesCustomDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FabricCreationInputPropertiesCustomDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'Azure' =>
      FabricCreationInputPropertiesCustomDetailsUnionAsAzureFabricCreationInput(
        AzureFabricCreationInput.fromMap(map),
      ),
    'InMageRcm' =>
      FabricCreationInputPropertiesCustomDetailsUnionAsInMageRcmFabricCreationInput(
        InMageRcmFabricCreationInput.fromMap(map),
      ),
    'VMwareV2' =>
      FabricCreationInputPropertiesCustomDetailsUnionAsVMwareV2FabricCreationInput(
        VMwareV2FabricCreationInput.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FabricCreationInputPropertiesCustomDetailsUnion discriminator',
    ),
  };
}

final class const FabricCreationInputPropertiesCustomDetailsUnionAsAzureFabricCreationInput(
  final AzureFabricCreationInput value,
) extends FabricCreationInputPropertiesCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'Azure', ...value.toMap()};
}

final class const FabricCreationInputPropertiesCustomDetailsUnionAsInMageRcmFabricCreationInput(
  final InMageRcmFabricCreationInput value,
) extends FabricCreationInputPropertiesCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}

final class const FabricCreationInputPropertiesCustomDetailsUnionAsVMwareV2FabricCreationInput(
  final VMwareV2FabricCreationInput value,
) extends FabricCreationInputPropertiesCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareV2',
    ...value.toMap(),
  };
}
