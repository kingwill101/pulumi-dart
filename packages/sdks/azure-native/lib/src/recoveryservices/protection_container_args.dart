import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_backup_server_container.dart';
import 'azure_iaa_sclassic_compute_vmcontainer.dart';
import 'azure_iaa_scompute_vmcontainer.dart';
import 'azure_sql_container.dart';
import 'azure_sqlagworkload_container_protection_container.dart';
import 'azure_storage_container.dart';
import 'azure_vmapp_container_protection_container.dart';
import 'azure_workload_container.dart';
import 'dpm_container.dart';
import 'generic_container.dart';
import 'iaa_svmcontainer.dart';
import 'mab_container.dart';

/// {@template pulumi_recoveryservices_protection_container_args_doc}
/// The set of arguments for ProtectionContainer.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_protection_container_args_doc}
class const ProtectionContainerArgs({
  /// Name of the container to be registered.
  final pulumi.Input<String?>? containerName,

  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Fabric name associated with the container.
  required final pulumi.Input<String> fabricName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// ProtectionContainerResource properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ProtectionContainerArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ProtectionContainerArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ProtectionContainerArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'eTag': ?eTag,
      'fabricName': fabricName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'containerType' wire property.
sealed class ProtectionContainerArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectionContainerArgsPropertiesUnion item => item,
    AzureBackupServerContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureBackupServerContainer(item),
    AzureSqlContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureSqlContainer(item),
    AzureWorkloadContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureWorkloadContainer(item),
    DpmContainer item => ProtectionContainerArgsPropertiesUnionAsDpmContainer(
      item,
    ),
    GenericContainer item =>
      ProtectionContainerArgsPropertiesUnionAsGenericContainer(item),
    IaaSVMContainer item =>
      ProtectionContainerArgsPropertiesUnionAsIaaSVMContainer(item),
    AzureIaaSClassicComputeVMContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureIaaSClassicComputeVMContainer(
        item,
      ),
    AzureIaaSComputeVMContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureIaaSComputeVMContainer(item),
    AzureSQLAGWorkloadContainerProtectionContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainer(
        item,
      ),
    AzureStorageContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureStorageContainer(item),
    AzureVMAppContainerProtectionContainer item =>
      ProtectionContainerArgsPropertiesUnionAsAzureVMAppContainerProtectionContainer(
        item,
      ),
    MabContainer item => ProtectionContainerArgsPropertiesUnionAsMabContainer(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ProtectionContainerArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectionContainerArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['containerType']) {
    'AzureBackupServerContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureBackupServerContainer(
        AzureBackupServerContainer.fromMap(map),
      ),
    'AzureSqlContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureSqlContainer(
        AzureSqlContainer.fromMap(map),
      ),
    'AzureWorkloadContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureWorkloadContainer(
        AzureWorkloadContainer.fromMap(map),
      ),
    'DPMContainer' => ProtectionContainerArgsPropertiesUnionAsDpmContainer(
      DpmContainer.fromMap(map),
    ),
    'GenericContainer' =>
      ProtectionContainerArgsPropertiesUnionAsGenericContainer(
        GenericContainer.fromMap(map),
      ),
    'IaasVMContainer' =>
      ProtectionContainerArgsPropertiesUnionAsIaaSVMContainer(
        IaaSVMContainer.fromMap(map),
      ),
    'Microsoft.ClassicCompute/virtualMachines' =>
      ProtectionContainerArgsPropertiesUnionAsAzureIaaSClassicComputeVMContainer(
        AzureIaaSClassicComputeVMContainer.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      ProtectionContainerArgsPropertiesUnionAsAzureIaaSComputeVMContainer(
        AzureIaaSComputeVMContainer.fromMap(map),
      ),
    'SQLAGWorkLoadContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainer(
        AzureSQLAGWorkloadContainerProtectionContainer.fromMap(map),
      ),
    'StorageContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureStorageContainer(
        AzureStorageContainer.fromMap(map),
      ),
    'VMAppContainer' =>
      ProtectionContainerArgsPropertiesUnionAsAzureVMAppContainerProtectionContainer(
        AzureVMAppContainerProtectionContainer.fromMap(map),
      ),
    'Windows' => ProtectionContainerArgsPropertiesUnionAsMabContainer(
      MabContainer.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ProtectionContainerArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureBackupServerContainer(
  final AzureBackupServerContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureBackupServerContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureSqlContainer(
  final AzureSqlContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureSqlContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureWorkloadContainer(
  final AzureWorkloadContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureWorkloadContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsDpmContainer(
  final DpmContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'DPMContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsGenericContainer(
  final GenericContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'GenericContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsIaaSVMContainer(
  final IaaSVMContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'IaasVMContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureIaaSClassicComputeVMContainer(
  final AzureIaaSClassicComputeVMContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Microsoft.ClassicCompute/virtualMachines',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureIaaSComputeVMContainer(
  final AzureIaaSComputeVMContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainer(
  final AzureSQLAGWorkloadContainerProtectionContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'SQLAGWorkLoadContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureStorageContainer(
  final AzureStorageContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'StorageContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsAzureVMAppContainerProtectionContainer(
  final AzureVMAppContainerProtectionContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'VMAppContainer',
    ...value.toMap(),
  };
}

final class const ProtectionContainerArgsPropertiesUnionAsMabContainer(
  final MabContainer value,
) extends ProtectionContainerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Windows',
    ...value.toMap(),
  };
}
