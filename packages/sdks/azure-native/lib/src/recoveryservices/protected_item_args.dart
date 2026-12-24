import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_fileshare_protected_item.dart';
import 'azure_iaa_sclassic_compute_vmprotected_item.dart';
import 'azure_iaa_scompute_vmprotected_item.dart';
import 'azure_iaa_svmprotected_item.dart';
import 'azure_sql_protected_item.dart';
import 'azure_vm_workload_protected_item.dart';
import 'azure_vm_workload_sapase_database_protected_item.dart';
import 'azure_vm_workload_saphana_database_protected_item.dart';
import 'azure_vm_workload_saphana_dbinstance_protected_item.dart';
import 'azure_vm_workload_sqldatabase_protected_item.dart';
import 'dpmprotected_item.dart';
import 'generic_protected_item.dart';
import 'mab_file_folder_protected_item.dart';

/// {@template pulumi_recoveryservices_protected_item_args_doc}
/// The set of arguments for ProtectedItem.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_protected_item_args_doc}
class const ProtectedItemArgs({
  /// Container name associated with the backup item.
  required final pulumi.Input<String> containerName,

  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Fabric name associated with the backup item.
  required final pulumi.Input<String> fabricName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// ProtectedItemResource properties
  final pulumi.Input<dynamic>? properties,

  /// Item name to be backed up.
  final pulumi.Input<String?>? protectedItemName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ProtectedItemArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ProtectedItemArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ProtectedItemArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'eTag': ?eTag,
      'fabricName': fabricName,
      'location': ?location,
      'properties': ?properties,
      'protectedItemName': ?protectedItemName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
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
      protectedItemName: pulumi.decodeOptionalInput(
        map['protectedItemName'],
        pulumi.decodeString,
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

/// Typed variants selected by the 'protectedItemType' wire property.
sealed class ProtectedItemArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectedItemArgsPropertiesUnion item => item,
    AzureFileshareProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureFileshareProtectedItem(item),
    AzureIaaSVMProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSVMProtectedItem(item),
    AzureVmWorkloadProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadProtectedItem(item),
    AzureVmWorkloadSAPAseDatabaseProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItem(
        item,
      ),
    AzureVmWorkloadSAPHanaDBInstanceProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItem(
        item,
      ),
    AzureVmWorkloadSAPHanaDatabaseProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItem(
        item,
      ),
    AzureVmWorkloadSQLDatabaseProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItem(
        item,
      ),
    DPMProtectedItem item => ProtectedItemArgsPropertiesUnionAsDPMProtectedItem(
      item,
    ),
    GenericProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsGenericProtectedItem(item),
    MabFileFolderProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsMabFileFolderProtectedItem(item),
    AzureIaaSClassicComputeVMProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItem(
        item,
      ),
    AzureIaaSComputeVMProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSComputeVMProtectedItem(item),
    AzureSqlProtectedItem item =>
      ProtectedItemArgsPropertiesUnionAsAzureSqlProtectedItem(item),
    Map map => pulumi.decodeObject(
      map,
      ProtectedItemArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectedItemArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['protectedItemType']) {
    'AzureFileShareProtectedItem' =>
      ProtectedItemArgsPropertiesUnionAsAzureFileshareProtectedItem(
        AzureFileshareProtectedItem.fromMap(map),
      ),
    'AzureIaaSVMProtectedItem' =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSVMProtectedItem(
        AzureIaaSVMProtectedItem.fromMap(map),
      ),
    'AzureVmWorkloadProtectedItem' =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadProtectedItem(
        AzureVmWorkloadProtectedItem.fromMap(map),
      ),
    'AzureVmWorkloadSAPAseDatabase' =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItem(
        AzureVmWorkloadSAPAseDatabaseProtectedItem.fromMap(map),
      ),
    'AzureVmWorkloadSAPHanaDBInstance' =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItem(
        AzureVmWorkloadSAPHanaDBInstanceProtectedItem.fromMap(map),
      ),
    'AzureVmWorkloadSAPHanaDatabase' =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItem(
        AzureVmWorkloadSAPHanaDatabaseProtectedItem.fromMap(map),
      ),
    'AzureVmWorkloadSQLDatabase' =>
      ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItem(
        AzureVmWorkloadSQLDatabaseProtectedItem.fromMap(map),
      ),
    'DPMProtectedItem' => ProtectedItemArgsPropertiesUnionAsDPMProtectedItem(
      DPMProtectedItem.fromMap(map),
    ),
    'GenericProtectedItem' =>
      ProtectedItemArgsPropertiesUnionAsGenericProtectedItem(
        GenericProtectedItem.fromMap(map),
      ),
    'MabFileFolderProtectedItem' =>
      ProtectedItemArgsPropertiesUnionAsMabFileFolderProtectedItem(
        MabFileFolderProtectedItem.fromMap(map),
      ),
    'Microsoft.ClassicCompute/virtualMachines' =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItem(
        AzureIaaSClassicComputeVMProtectedItem.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      ProtectedItemArgsPropertiesUnionAsAzureIaaSComputeVMProtectedItem(
        AzureIaaSComputeVMProtectedItem.fromMap(map),
      ),
    'Microsoft.Sql/servers/databases' =>
      ProtectedItemArgsPropertiesUnionAsAzureSqlProtectedItem(
        AzureSqlProtectedItem.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProtectedItemArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureFileshareProtectedItem(
  final AzureFileshareProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureFileShareProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureIaaSVMProtectedItem(
  final AzureIaaSVMProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureIaaSVMProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadProtectedItem(
  final AzureVmWorkloadProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItem(
  final AzureVmWorkloadSAPAseDatabaseProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPAseDatabase',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItem(
  final AzureVmWorkloadSAPHanaDBInstanceProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPHanaDBInstance',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItem(
  final AzureVmWorkloadSAPHanaDatabaseProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPHanaDatabase',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItem(
  final AzureVmWorkloadSQLDatabaseProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSQLDatabase',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsDPMProtectedItem(
  final DPMProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'DPMProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsGenericProtectedItem(
  final GenericProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'GenericProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsMabFileFolderProtectedItem(
  final MabFileFolderProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'MabFileFolderProtectedItem',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItem(
  final AzureIaaSClassicComputeVMProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.ClassicCompute/virtualMachines',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureIaaSComputeVMProtectedItem(
  final AzureIaaSComputeVMProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const ProtectedItemArgsPropertiesUnionAsAzureSqlProtectedItem(
  final AzureSqlProtectedItem value,
) extends ProtectedItemArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.Sql/servers/databases',
    ...value.toMap(),
  };
}
