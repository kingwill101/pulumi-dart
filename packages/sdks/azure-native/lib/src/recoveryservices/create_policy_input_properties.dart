import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_across_cluster_migration_policy_creation_input.dart';
import 'a2_apolicy_creation_input.dart';
import 'hyper_vreplica_azure_policy_input.dart';
import 'hyper_vreplica_blue_policy_input.dart';
import 'hyper_vreplica_policy_input.dart';
import 'in_mage_azure_v2_policy_input.dart';
import 'in_mage_policy_input.dart';
import 'in_mage_rcm_failback_policy_creation_input.dart';
import 'in_mage_rcm_policy_creation_input.dart';
import 'vmware_cbt_policy_creation_input.dart';

/// Policy creation properties.
class const CreatePolicyInputProperties({
  /// The ReplicationProviderSettings.
  final pulumi.Input<dynamic>? providerSpecificInput,
}) {
  /// Typed view of [providerSpecificInput].
  pulumi.Output<CreatePolicyInputPropertiesProviderSpecificInputUnion?>?
  get providerSpecificInputValue => switch (providerSpecificInput) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        CreatePolicyInputPropertiesProviderSpecificInputUnion?
      >(
        input,
        (value) => value == null
            ? null
            : CreatePolicyInputPropertiesProviderSpecificInputUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'providerSpecificInput': ?providerSpecificInput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerSpecificInput: pulumi.decodeOptionalInput(
        map['providerSpecificInput'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class CreatePolicyInputPropertiesProviderSpecificInputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreatePolicyInputPropertiesProviderSpecificInputUnion item => item,
    A2APolicyCreationInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2APolicyCreationInput(
        item,
      ),
    A2ACrossClusterMigrationPolicyCreationInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2ACrossClusterMigrationPolicyCreationInput(
        item,
      ),
    HyperVReplicaPolicyInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaPolicyInput(
        item,
      ),
    HyperVReplicaBluePolicyInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaBluePolicyInput(
        item,
      ),
    HyperVReplicaAzurePolicyInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaAzurePolicyInput(
        item,
      ),
    InMagePolicyInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMagePolicyInput(
        item,
      ),
    InMageAzureV2PolicyInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageAzureV2PolicyInput(
        item,
      ),
    InMageRcmPolicyCreationInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmPolicyCreationInput(
        item,
      ),
    InMageRcmFailbackPolicyCreationInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmFailbackPolicyCreationInput(
        item,
      ),
    VMwareCbtPolicyCreationInput item =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsVMwareCbtPolicyCreationInput(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CreatePolicyInputPropertiesProviderSpecificInputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreatePolicyInputPropertiesProviderSpecificInputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'A2A' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2APolicyCreationInput(
        A2APolicyCreationInput.fromMap(map),
      ),
    'A2ACrossClusterMigration' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2ACrossClusterMigrationPolicyCreationInput(
        A2ACrossClusterMigrationPolicyCreationInput.fromMap(map),
      ),
    'HyperVReplica2012' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaPolicyInput(
        HyperVReplicaPolicyInput.fromMap(map),
      ),
    'HyperVReplica2012R2' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaBluePolicyInput(
        HyperVReplicaBluePolicyInput.fromMap(map),
      ),
    'HyperVReplicaAzure' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaAzurePolicyInput(
        HyperVReplicaAzurePolicyInput.fromMap(map),
      ),
    'InMage' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMagePolicyInput(
        InMagePolicyInput.fromMap(map),
      ),
    'InMageAzureV2' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageAzureV2PolicyInput(
        InMageAzureV2PolicyInput.fromMap(map),
      ),
    'InMageRcm' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmPolicyCreationInput(
        InMageRcmPolicyCreationInput.fromMap(map),
      ),
    'InMageRcmFailback' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmFailbackPolicyCreationInput(
        InMageRcmFailbackPolicyCreationInput.fromMap(map),
      ),
    'VMwareCbt' =>
      CreatePolicyInputPropertiesProviderSpecificInputUnionAsVMwareCbtPolicyCreationInput(
        VMwareCbtPolicyCreationInput.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreatePolicyInputPropertiesProviderSpecificInputUnion discriminator',
    ),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2APolicyCreationInput(
  final A2APolicyCreationInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'A2A', ...value.toMap()};
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsA2ACrossClusterMigrationPolicyCreationInput(
  final A2ACrossClusterMigrationPolicyCreationInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'A2ACrossClusterMigration',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaPolicyInput(
  final HyperVReplicaPolicyInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplica2012',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaBluePolicyInput(
  final HyperVReplicaBluePolicyInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplica2012R2',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsHyperVReplicaAzurePolicyInput(
  final HyperVReplicaAzurePolicyInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplicaAzure',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMagePolicyInput(
  final InMagePolicyInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'InMage', ...value.toMap()};
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageAzureV2PolicyInput(
  final InMageAzureV2PolicyInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageAzureV2',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmPolicyCreationInput(
  final InMageRcmPolicyCreationInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsInMageRcmFailbackPolicyCreationInput(
  final InMageRcmFailbackPolicyCreationInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcmFailback',
    ...value.toMap(),
  };
}

final class const CreatePolicyInputPropertiesProviderSpecificInputUnionAsVMwareCbtPolicyCreationInput(
  final VMwareCbtPolicyCreationInput value,
) extends CreatePolicyInputPropertiesProviderSpecificInputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareCbt',
    ...value.toMap(),
  };
}
