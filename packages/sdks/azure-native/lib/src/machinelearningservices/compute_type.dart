import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of compute
enum ComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aKS("AKS"),
  kubernetes("Kubernetes"),
  amlCompute("AmlCompute"),
  computeInstance("ComputeInstance"),
  dataFactory("DataFactory"),
  virtualMachine("VirtualMachine"),
  hDInsight("HDInsight"),
  databricks("Databricks"),
  dataLakeAnalytics("DataLakeAnalytics"),
  synapseSpark("SynapseSpark");

  static ComputeType fromValue(String value) => switch (value) {
    "AKS" => .aKS,
    "Kubernetes" => .kubernetes,
    "AmlCompute" => .amlCompute,
    "ComputeInstance" => .computeInstance,
    "DataFactory" => .dataFactory,
    "VirtualMachine" => .virtualMachine,
    "HDInsight" => .hDInsight,
    "Databricks" => .databricks,
    "DataLakeAnalytics" => .dataLakeAnalytics,
    "SynapseSpark" => .synapseSpark,
    _ => throw ArgumentError('Unknown ComputeType value: $value'),
  };
}
