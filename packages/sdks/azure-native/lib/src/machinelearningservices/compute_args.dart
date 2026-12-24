import 'package:pulumi/pulumi.dart' as pulumi;

import 'aks.dart';
import 'aml_compute.dart';
import 'compute_instance.dart';
import 'data_factory.dart';
import 'data_lake_analytics.dart';
import 'databricks.dart';
import 'hdinsight.dart';
import 'kubernetes.dart';
import 'managed_service_identity.dart';
import 'sku.dart';
import 'synapse_spark.dart';
import 'virtual_machine.dart';

/// {@template pulumi_machinelearningservices_compute_args_doc}
/// The set of arguments for Compute.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_compute_args_doc}
class const ComputeArgs({
  /// Name of the Azure Machine Learning compute.
  final pulumi.Input<String?>? computeName,

  /// The identity of the resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku of the workspace.
  final pulumi.Input<Sku?>? sku,

  /// Contains resource tags defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ComputeArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<ComputeArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : ComputeArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeName': ?computeName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeName: pulumi.decodeOptionalInput(
        map['computeName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'computeType' wire property.
sealed class ComputeArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ComputeArgsPropertiesUnion item => item,
    AKS item => ComputeArgsPropertiesUnionAsAKS(item),
    AmlCompute item => ComputeArgsPropertiesUnionAsAmlCompute(item),
    ComputeInstance item => ComputeArgsPropertiesUnionAsComputeInstance(item),
    DataFactory item => ComputeArgsPropertiesUnionAsDataFactory(item),
    DataLakeAnalytics item => ComputeArgsPropertiesUnionAsDataLakeAnalytics(
      item,
    ),
    Databricks item => ComputeArgsPropertiesUnionAsDatabricks(item),
    HDInsight item => ComputeArgsPropertiesUnionAsHDInsight(item),
    Kubernetes item => ComputeArgsPropertiesUnionAsKubernetes(item),
    SynapseSpark item => ComputeArgsPropertiesUnionAsSynapseSpark(item),
    VirtualMachine item => ComputeArgsPropertiesUnionAsVirtualMachine(item),
    Map map => pulumi.decodeObject(map, ComputeArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ComputeArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['computeType']) {
    'AKS' => ComputeArgsPropertiesUnionAsAKS(AKS.fromMap(map)),
    'AmlCompute' => ComputeArgsPropertiesUnionAsAmlCompute(
      AmlCompute.fromMap(map),
    ),
    'ComputeInstance' => ComputeArgsPropertiesUnionAsComputeInstance(
      ComputeInstance.fromMap(map),
    ),
    'DataFactory' => ComputeArgsPropertiesUnionAsDataFactory(
      DataFactory.fromMap(map),
    ),
    'DataLakeAnalytics' => ComputeArgsPropertiesUnionAsDataLakeAnalytics(
      DataLakeAnalytics.fromMap(map),
    ),
    'Databricks' => ComputeArgsPropertiesUnionAsDatabricks(
      Databricks.fromMap(map),
    ),
    'HDInsight' => ComputeArgsPropertiesUnionAsHDInsight(
      HDInsight.fromMap(map),
    ),
    'Kubernetes' => ComputeArgsPropertiesUnionAsKubernetes(
      Kubernetes.fromMap(map),
    ),
    'SynapseSpark' => ComputeArgsPropertiesUnionAsSynapseSpark(
      SynapseSpark.fromMap(map),
    ),
    'VirtualMachine' => ComputeArgsPropertiesUnionAsVirtualMachine(
      VirtualMachine.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ComputeArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ComputeArgsPropertiesUnionAsAKS(final AKS value)
    extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'computeType': 'AKS', ...value.toMap()};
}

final class const ComputeArgsPropertiesUnionAsAmlCompute(final AmlCompute value)
    extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'AmlCompute',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsComputeInstance(
  final ComputeInstance value,
) extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'ComputeInstance',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsDataFactory(
  final DataFactory value,
) extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'DataFactory',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsDataLakeAnalytics(
  final DataLakeAnalytics value,
) extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'DataLakeAnalytics',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsDatabricks(final Databricks value)
    extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'Databricks',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsHDInsight(final HDInsight value)
    extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'HDInsight',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsKubernetes(final Kubernetes value)
    extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'Kubernetes',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsSynapseSpark(
  final SynapseSpark value,
) extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'SynapseSpark',
    ...value.toMap(),
  };
}

final class const ComputeArgsPropertiesUnionAsVirtualMachine(
  final VirtualMachine value,
) extends ComputeArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'VirtualMachine',
    ...value.toMap(),
  };
}
