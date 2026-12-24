import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_across_cluster_migration_enable_protection_input.dart';
import 'a2_aenable_protection_input.dart';
import 'hyper_vreplica_azure_enable_protection_input.dart';
import 'in_mage_azure_v2_enable_protection_input.dart';
import 'in_mage_enable_protection_input.dart';
import 'in_mage_rcm_enable_protection_input.dart';

/// Enable protection input properties.
class const EnableProtectionInputProperties({
  /// The Policy Id.
  final pulumi.Input<String?>? policyId,

  /// The protectable item Id.
  final pulumi.Input<String?>? protectableItemId,

  /// The ReplicationProviderInput. For HyperVReplicaAzure provider, it will be AzureEnableProtectionInput object. For San provider, it will be SanEnableProtectionInput object. For HyperVReplicaAzure provider, it can be null.
  final pulumi.Input<dynamic>? providerSpecificDetails,
}) {
  /// Typed view of [providerSpecificDetails].
  pulumi.Output<EnableProtectionInputPropertiesProviderSpecificDetailsUnion?>?
  get providerSpecificDetailsValue => switch (providerSpecificDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        EnableProtectionInputPropertiesProviderSpecificDetailsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : EnableProtectionInputPropertiesProviderSpecificDetailsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'protectableItemId': ?protectableItemId,
      'providerSpecificDetails': ?providerSpecificDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      protectableItemId: pulumi.decodeOptionalInput(
        map['protectableItemId'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class EnableProtectionInputPropertiesProviderSpecificDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EnableProtectionInputPropertiesProviderSpecificDetailsUnion item => item,
    A2AEnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2AEnableProtectionInput(
        item,
      ),
    A2ACrossClusterMigrationEnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2ACrossClusterMigrationEnableProtectionInput(
        item,
      ),
    HyperVReplicaAzureEnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsHyperVReplicaAzureEnableProtectionInput(
        item,
      ),
    InMageEnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageEnableProtectionInput(
        item,
      ),
    InMageAzureV2EnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageAzureV2EnableProtectionInput(
        item,
      ),
    InMageRcmEnableProtectionInput item =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageRcmEnableProtectionInput(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EnableProtectionInputPropertiesProviderSpecificDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EnableProtectionInputPropertiesProviderSpecificDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'A2A' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2AEnableProtectionInput(
        A2AEnableProtectionInput.fromMap(map),
      ),
    'A2ACrossClusterMigration' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2ACrossClusterMigrationEnableProtectionInput(
        A2ACrossClusterMigrationEnableProtectionInput.fromMap(map),
      ),
    'HyperVReplicaAzure' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsHyperVReplicaAzureEnableProtectionInput(
        HyperVReplicaAzureEnableProtectionInput.fromMap(map),
      ),
    'InMage' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageEnableProtectionInput(
        InMageEnableProtectionInput.fromMap(map),
      ),
    'InMageAzureV2' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageAzureV2EnableProtectionInput(
        InMageAzureV2EnableProtectionInput.fromMap(map),
      ),
    'InMageRcm' =>
      EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageRcmEnableProtectionInput(
        InMageRcmEnableProtectionInput.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EnableProtectionInputPropertiesProviderSpecificDetailsUnion discriminator',
    ),
  };
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2AEnableProtectionInput(
  final A2AEnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'A2A', ...value.toMap()};
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsA2ACrossClusterMigrationEnableProtectionInput(
  final A2ACrossClusterMigrationEnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'A2ACrossClusterMigration',
    ...value.toMap(),
  };
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsHyperVReplicaAzureEnableProtectionInput(
  final HyperVReplicaAzureEnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplicaAzure',
    ...value.toMap(),
  };
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageEnableProtectionInput(
  final InMageEnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'InMage', ...value.toMap()};
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageAzureV2EnableProtectionInput(
  final InMageAzureV2EnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageAzureV2',
    ...value.toMap(),
  };
}

final class const EnableProtectionInputPropertiesProviderSpecificDetailsUnionAsInMageRcmEnableProtectionInput(
  final InMageRcmEnableProtectionInput value,
) extends EnableProtectionInputPropertiesProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}
