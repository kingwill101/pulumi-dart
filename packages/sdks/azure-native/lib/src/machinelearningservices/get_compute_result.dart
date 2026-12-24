import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksresponse.dart';
import 'aml_compute_response.dart';
import 'compute_instance_response.dart';
import 'data_factory_response.dart';
import 'data_lake_analytics_response.dart';
import 'databricks_response.dart';
import 'hdinsight_response.dart';
import 'kubernetes_response.dart';
import 'managed_service_identity_response.dart';
import 'sku_response.dart';
import 'synapse_spark_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_response.dart';

/// Result data returned by getCompute.
class const GetComputeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final ManagedServiceIdentityResponse? identity,

  /// Specifies the location of the resource.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// The sku of the workspace.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Contains resource tags defined as key/value pairs.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetComputeResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetComputeResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'computeType' wire property.
sealed class GetComputeResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetComputeResultPropertiesUnion item => item,
    AKSResponse item => GetComputeResultPropertiesUnionAsAKSResponse(item),
    AmlComputeResponse item =>
      GetComputeResultPropertiesUnionAsAmlComputeResponse(item),
    ComputeInstanceResponse item =>
      GetComputeResultPropertiesUnionAsComputeInstanceResponse(item),
    DataFactoryResponse item =>
      GetComputeResultPropertiesUnionAsDataFactoryResponse(item),
    DataLakeAnalyticsResponse item =>
      GetComputeResultPropertiesUnionAsDataLakeAnalyticsResponse(item),
    DatabricksResponse item =>
      GetComputeResultPropertiesUnionAsDatabricksResponse(item),
    HDInsightResponse item =>
      GetComputeResultPropertiesUnionAsHDInsightResponse(item),
    KubernetesResponse item =>
      GetComputeResultPropertiesUnionAsKubernetesResponse(item),
    SynapseSparkResponse item =>
      GetComputeResultPropertiesUnionAsSynapseSparkResponse(item),
    VirtualMachineResponse item =>
      GetComputeResultPropertiesUnionAsVirtualMachineResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetComputeResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetComputeResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['computeType']) {
    'AKS' => GetComputeResultPropertiesUnionAsAKSResponse(
      AKSResponse.fromMap(map),
    ),
    'AmlCompute' => GetComputeResultPropertiesUnionAsAmlComputeResponse(
      AmlComputeResponse.fromMap(map),
    ),
    'ComputeInstance' =>
      GetComputeResultPropertiesUnionAsComputeInstanceResponse(
        ComputeInstanceResponse.fromMap(map),
      ),
    'DataFactory' => GetComputeResultPropertiesUnionAsDataFactoryResponse(
      DataFactoryResponse.fromMap(map),
    ),
    'DataLakeAnalytics' =>
      GetComputeResultPropertiesUnionAsDataLakeAnalyticsResponse(
        DataLakeAnalyticsResponse.fromMap(map),
      ),
    'Databricks' => GetComputeResultPropertiesUnionAsDatabricksResponse(
      DatabricksResponse.fromMap(map),
    ),
    'HDInsight' => GetComputeResultPropertiesUnionAsHDInsightResponse(
      HDInsightResponse.fromMap(map),
    ),
    'Kubernetes' => GetComputeResultPropertiesUnionAsKubernetesResponse(
      KubernetesResponse.fromMap(map),
    ),
    'SynapseSpark' => GetComputeResultPropertiesUnionAsSynapseSparkResponse(
      SynapseSparkResponse.fromMap(map),
    ),
    'VirtualMachine' => GetComputeResultPropertiesUnionAsVirtualMachineResponse(
      VirtualMachineResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetComputeResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetComputeResultPropertiesUnionAsAKSResponse(
  final AKSResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'computeType': 'AKS', ...value.toMap()};
}

final class const GetComputeResultPropertiesUnionAsAmlComputeResponse(
  final AmlComputeResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'AmlCompute',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsComputeInstanceResponse(
  final ComputeInstanceResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'ComputeInstance',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsDataFactoryResponse(
  final DataFactoryResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'DataFactory',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsDataLakeAnalyticsResponse(
  final DataLakeAnalyticsResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'DataLakeAnalytics',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsDatabricksResponse(
  final DatabricksResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'Databricks',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsHDInsightResponse(
  final HDInsightResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'HDInsight',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsKubernetesResponse(
  final KubernetesResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'Kubernetes',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsSynapseSparkResponse(
  final SynapseSparkResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'SynapseSpark',
    ...value.toMap(),
  };
}

final class const GetComputeResultPropertiesUnionAsVirtualMachineResponse(
  final VirtualMachineResponse value,
) extends GetComputeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeType': 'VirtualMachine',
    ...value.toMap(),
  };
}
