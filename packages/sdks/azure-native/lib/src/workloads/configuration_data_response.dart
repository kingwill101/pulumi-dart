// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP instance specific configuration data.
class const ConfigurationDataResponse({
  /// Provide the CPU value of the server. For example, 16, 32 etc.
  required final pulumi.Input<int> cpu,

  /// Provide the CPU clock speed of the server in MHz. This should be a non-zero value. For example, 2100.
  required final pulumi.Input<int> cpuInMhz,

  /// Provide the CPU architecture type of the server. For example, Xeon Platinum 8171M, Xeon E5-2673 v3.
  required final pulumi.Input<String> cpuType,

  /// The database of this is a server instance. Applicable only if SAP instance type for this server instance is 'DB'.
  required final pulumi.Input<String> databaseType,

  /// Provide the HW manufacturer company of the server.  For example, Microsoft Corporation.
  required final pulumi.Input<String> hardwareManufacturer,

  /// Specify if the Hardware is a physical server or virtual machine.
  required final pulumi.Input<String> model,

  /// Provide the RAM of the server. This should be a non-zero value. For example, 256.
  required final pulumi.Input<int> ram,

  /// Provide the SAPS for each server of the SAP system. This should be a non-zero value. For example, 1000.
  required final pulumi.Input<int> saps,

  /// Provide the target HANA database size you need. Applicable only if SAP instance type for this server instance is 'DB' and you are migrating an AnyDb database to SAP S/4HANA.
  required final pulumi.Input<int> targetHanaRamSizeGB,

  /// Provide the total disk IOPS capacity. Add the disk volume for each individual disk and provide the sum total in this field.
  required final pulumi.Input<int> totalDiskIops,

  /// Provide the total disk volume capacity in GB. Add the disk volume for each individual disks and provide the total sum in this field.
  required final pulumi.Input<int> totalDiskSizeGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'cpuInMhz': cpuInMhz,
      'cpuType': cpuType,
      'databaseType': databaseType,
      'hardwareManufacturer': hardwareManufacturer,
      'model': model,
      'ram': ram,
      'saps': saps,
      'targetHanaRamSizeGB': targetHanaRamSizeGB,
      'totalDiskIops': totalDiskIops,
      'totalDiskSizeGB': totalDiskSizeGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt),
      cpuInMhz: pulumi.decodeInput(map['cpuInMhz'], pulumi.decodeInt),
      cpuType: pulumi.decodeInput(map['cpuType'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      hardwareManufacturer: pulumi.decodeInput(
        map['hardwareManufacturer'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      ram: pulumi.decodeInput(map['ram'], pulumi.decodeInt),
      saps: pulumi.decodeInput(map['saps'], pulumi.decodeInt),
      targetHanaRamSizeGB: pulumi.decodeInput(
        map['targetHanaRamSizeGB'],
        pulumi.decodeInt,
      ),
      totalDiskIops: pulumi.decodeInput(map['totalDiskIops'], pulumi.decodeInt),
      totalDiskSizeGB: pulumi.decodeInput(
        map['totalDiskSizeGB'],
        pulumi.decodeInt,
      ),
    );
  }
}
