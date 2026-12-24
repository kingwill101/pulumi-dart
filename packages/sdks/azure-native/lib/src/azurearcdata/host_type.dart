import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of host for Azure Arc SQL Server
enum HostType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureVirtualMachine("Azure Virtual Machine"),
  valueAzureVMWareVirtualMachine("Azure VMWare Virtual Machine"),
  valueAzureKubernetesService("Azure Kubernetes Service"),
  valueAWSVMWareVirtualMachine("AWS VMWare Virtual Machine"),
  valueAWSKubernetesService("AWS Kubernetes Service"),
  valueGCPVMWareVirtualMachine("GCP VMWare Virtual Machine"),
  valueGCPKubernetesService("GCP Kubernetes Service"),
  valueContainer("Container"),
  valueVirtualMachine("Virtual Machine"),
  valuePhysicalServer("Physical Server"),
  valueAWSVirtualMachine("AWS Virtual Machine"),
  valueGCPVirtualMachine("GCP Virtual Machine"),
  valueOther("Other");

  static HostType fromValue(String value) => switch (value) {
    "Azure Virtual Machine" => .valueAzureVirtualMachine,
    "Azure VMWare Virtual Machine" => .valueAzureVMWareVirtualMachine,
    "Azure Kubernetes Service" => .valueAzureKubernetesService,
    "AWS VMWare Virtual Machine" => .valueAWSVMWareVirtualMachine,
    "AWS Kubernetes Service" => .valueAWSKubernetesService,
    "GCP VMWare Virtual Machine" => .valueGCPVMWareVirtualMachine,
    "GCP Kubernetes Service" => .valueGCPKubernetesService,
    "Container" => .valueContainer,
    "Virtual Machine" => .valueVirtualMachine,
    "Physical Server" => .valuePhysicalServer,
    "AWS Virtual Machine" => .valueAWSVirtualMachine,
    "GCP Virtual Machine" => .valueGCPVirtualMachine,
    "Other" => .valueOther,
    _ => throw ArgumentError('Unknown HostType value: $value'),
  };
}
