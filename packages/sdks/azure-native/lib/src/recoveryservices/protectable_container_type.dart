import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
/// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
/// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
/// Backup is VMAppContainer
enum ProtectableContainerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueUnknown("Unknown"),
  valueIaasVMContainer("IaasVMContainer"),
  valueIaasVMServiceContainer("IaasVMServiceContainer"),
  valueDPMContainer("DPMContainer"),
  valueAzureBackupServerContainer("AzureBackupServerContainer"),
  valueMABContainer("MABContainer"),
  valueCluster("Cluster"),
  valueAzureSqlContainer("AzureSqlContainer"),
  valueWindows("Windows"),
  valueVCenter("VCenter"),
  valueVMAppContainer("VMAppContainer"),
  valueSQLAGWorkLoadContainer("SQLAGWorkLoadContainer"),
  valueStorageContainer("StorageContainer"),
  valueGenericContainer("GenericContainer"),
  valueMicrosoftClassicComputeVirtualMachines(
    "Microsoft.ClassicCompute/virtualMachines",
  ),
  valueMicrosoftComputeVirtualMachines("Microsoft.Compute/virtualMachines"),
  valueAzureWorkloadContainer("AzureWorkloadContainer");

  static ProtectableContainerType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Unknown" => .valueUnknown,
    "IaasVMContainer" => .valueIaasVMContainer,
    "IaasVMServiceContainer" => .valueIaasVMServiceContainer,
    "DPMContainer" => .valueDPMContainer,
    "AzureBackupServerContainer" => .valueAzureBackupServerContainer,
    "MABContainer" => .valueMABContainer,
    "Cluster" => .valueCluster,
    "AzureSqlContainer" => .valueAzureSqlContainer,
    "Windows" => .valueWindows,
    "VCenter" => .valueVCenter,
    "VMAppContainer" => .valueVMAppContainer,
    "SQLAGWorkLoadContainer" => .valueSQLAGWorkLoadContainer,
    "StorageContainer" => .valueStorageContainer,
    "GenericContainer" => .valueGenericContainer,
    "Microsoft.ClassicCompute/virtualMachines" =>
      .valueMicrosoftClassicComputeVirtualMachines,
    "Microsoft.Compute/virtualMachines" =>
      .valueMicrosoftComputeVirtualMachines,
    "AzureWorkloadContainer" => .valueAzureWorkloadContainer,
    _ => throw ArgumentError('Unknown ProtectableContainerType value: $value'),
  };
}
