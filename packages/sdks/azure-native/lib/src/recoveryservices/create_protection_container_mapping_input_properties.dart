import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_acontainer_mapping_input.dart';
import 'vmware_cbt_container_mapping_input.dart';

/// Configure pairing input properties.
class const CreateProtectionContainerMappingInputProperties({
  /// Applicable policy.
  final pulumi.Input<String?>? policyId,

  /// Provider specific input for pairing.
  final pulumi.Input<dynamic>? providerSpecificInput,

  /// The target unique protection container name.
  final pulumi.Input<String?>? targetProtectionContainerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'providerSpecificInput': ?providerSpecificInput,
      'targetProtectionContainerId': ?targetProtectionContainerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      providerSpecificInput: pulumi.decodeOptionalInput(
        map['providerSpecificInput'],
        (value) => value,
      ),
      targetProtectionContainerId: pulumi.decodeOptionalInput(
        map['targetProtectionContainerId'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'A2A' =>
      CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnionAsA2AContainerMappingInput(
        A2AContainerMappingInput.fromMap(map),
      ),
    'VMwareCbt' =>
      CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnionAsVMwareCbtContainerMappingInput(
        VMwareCbtContainerMappingInput.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnion discriminator',
    ),
  };
}

final class const CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnionAsA2AContainerMappingInput(
  final A2AContainerMappingInput value,
) extends
    CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'A2A', ...value.toMap()};
}

final class const CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnionAsVMwareCbtContainerMappingInput(
  final VMwareCbtContainerMappingInput value,
) extends
    CreateProtectionContainerMappingInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareCbt',
    ...value.toMap(),
  };
}
