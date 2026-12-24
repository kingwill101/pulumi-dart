// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_assessment.dart';
import 'virtual_machine_auto_backup.dart';
import 'virtual_machine_auto_patching.dart';
import 'virtual_machine_key_vault_credential.dart';
import 'virtual_machine_sql_instance.dart';
import 'virtual_machine_storage_configuration.dart';
import 'virtual_machine_wsfc_domain_credential.dart';

/// {@template pulumi_mssql_virtual_machine_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_mssql_virtual_machine_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// An `assessment` block as defined below.
  final pulumi.Input<VirtualMachineAssessment?>? assessment,

  /// An `autoBackup` block as defined below. This block can be added to an existing resource, but removing this block forces a new resource to be created.
  final pulumi.Input<VirtualMachineAutoBackup?>? autoBackup,

  /// An `autoPatching` block as defined below.
  final pulumi.Input<VirtualMachineAutoPatching?>? autoPatching,

  /// An `keyVaultCredential` block as defined below.
  final pulumi.Input<VirtualMachineKeyVaultCredential?>? keyVaultCredential,

  /// Should R Services be enabled?
  final pulumi.Input<bool?>? rServicesEnabled,

  /// The SQL Server port. Defaults to `1433`.
  final pulumi.Input<int?>? sqlConnectivityPort,

  /// The connectivity type used for this SQL Server. Possible values are `LOCAL`, `PRIVATE` and `PUBLIC`. Defaults to `PRIVATE`.
  final pulumi.Input<String?>? sqlConnectivityType,

  /// The SQL Server sysadmin login password.
  final pulumi.Input<String?>? sqlConnectivityUpdatePassword,

  /// The SQL Server sysadmin login to create.
  final pulumi.Input<String?>? sqlConnectivityUpdateUsername,

  /// A `sqlInstance` block as defined below.
  final pulumi.Input<VirtualMachineSqlInstance?>? sqlInstance,

  /// The SQL Server license type. Possible values are `AHUB` (Azure Hybrid Benefit), `DR` (Disaster Recovery), and `PAYG` (Pay-As-You-Go). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sqlLicenseType,

  /// The ID of the SQL Virtual Machine Group that the SQL Virtual Machine belongs to.
  final pulumi.Input<String?>? sqlVirtualMachineGroupId,

  /// An `storageConfiguration` block as defined below.
  final pulumi.Input<VirtualMachineStorageConfiguration?>? storageConfiguration,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,

  /// A `wsfcDomainCredential` block as defined below
  final pulumi.Input<VirtualMachineWsfcDomainCredential?>? wsfcDomainCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessment':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAssessment,
            Map<String, dynamic>
          >(assessment, (value) => value.toMap()),
      'autoBackup':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAutoBackup,
            Map<String, dynamic>
          >(autoBackup, (value) => value.toMap()),
      'autoPatching':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAutoPatching,
            Map<String, dynamic>
          >(autoPatching, (value) => value.toMap()),
      'keyVaultCredential':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineKeyVaultCredential,
            Map<String, dynamic>
          >(keyVaultCredential, (value) => value.toMap()),
      'rServicesEnabled': ?rServicesEnabled,
      'sqlConnectivityPort': ?sqlConnectivityPort,
      'sqlConnectivityType': ?sqlConnectivityType,
      'sqlConnectivityUpdatePassword': ?sqlConnectivityUpdatePassword,
      'sqlConnectivityUpdateUsername': ?sqlConnectivityUpdateUsername,
      'sqlInstance':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineSqlInstance,
            Map<String, dynamic>
          >(sqlInstance, (value) => value.toMap()),
      'sqlLicenseType': ?sqlLicenseType,
      'sqlVirtualMachineGroupId': ?sqlVirtualMachineGroupId,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'virtualMachineId': virtualMachineId,
      'wsfcDomainCredential':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineWsfcDomainCredential,
            Map<String, dynamic>
          >(wsfcDomainCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessment: pulumi.decodeOptionalObjectInput(
        map['assessment'],
        VirtualMachineAssessment.fromMap,
      ),
      autoBackup: pulumi.decodeOptionalObjectInput(
        map['autoBackup'],
        VirtualMachineAutoBackup.fromMap,
      ),
      autoPatching: pulumi.decodeOptionalObjectInput(
        map['autoPatching'],
        VirtualMachineAutoPatching.fromMap,
      ),
      keyVaultCredential: pulumi.decodeOptionalObjectInput(
        map['keyVaultCredential'],
        VirtualMachineKeyVaultCredential.fromMap,
      ),
      rServicesEnabled: pulumi.decodeOptionalInput(
        map['rServicesEnabled'],
        pulumi.decodeBool,
      ),
      sqlConnectivityPort: pulumi.decodeOptionalInput(
        map['sqlConnectivityPort'],
        pulumi.decodeInt,
      ),
      sqlConnectivityType: pulumi.decodeOptionalInput(
        map['sqlConnectivityType'],
        pulumi.decodeString,
      ),
      sqlConnectivityUpdatePassword: pulumi.decodeOptionalInput(
        map['sqlConnectivityUpdatePassword'],
        pulumi.decodeString,
      ),
      sqlConnectivityUpdateUsername: pulumi.decodeOptionalInput(
        map['sqlConnectivityUpdateUsername'],
        pulumi.decodeString,
      ),
      sqlInstance: pulumi.decodeOptionalObjectInput(
        map['sqlInstance'],
        VirtualMachineSqlInstance.fromMap,
      ),
      sqlLicenseType: pulumi.decodeOptionalInput(
        map['sqlLicenseType'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineGroupId: pulumi.decodeOptionalInput(
        map['sqlVirtualMachineGroupId'],
        pulumi.decodeString,
      ),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        VirtualMachineStorageConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      wsfcDomainCredential: pulumi.decodeOptionalObjectInput(
        map['wsfcDomainCredential'],
        VirtualMachineWsfcDomainCredential.fromMap,
      ),
    );
  }
}
