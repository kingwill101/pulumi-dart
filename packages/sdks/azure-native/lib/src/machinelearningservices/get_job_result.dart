import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_mljob_response.dart';
import 'command_job_response.dart';
import 'pipeline_job_response.dart';
import 'spark_job_response.dart';
import 'sweep_job_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// [Required] Additional attributes of the entity.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetJobResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(properties, GetJobResultPropertiesUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class GetJobResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetJobResultPropertiesUnion item => item,
    AutoMLJobResponse item => GetJobResultPropertiesUnionAsAutoMLJobResponse(
      item,
    ),
    CommandJobResponse item => GetJobResultPropertiesUnionAsCommandJobResponse(
      item,
    ),
    PipelineJobResponse item =>
      GetJobResultPropertiesUnionAsPipelineJobResponse(item),
    SparkJobResponse item => GetJobResultPropertiesUnionAsSparkJobResponse(
      item,
    ),
    SweepJobResponse item => GetJobResultPropertiesUnionAsSweepJobResponse(
      item,
    ),
    Map map => pulumi.decodeObject(map, GetJobResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetJobResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'AutoML' => GetJobResultPropertiesUnionAsAutoMLJobResponse(
      AutoMLJobResponse.fromMap(map),
    ),
    'Command' => GetJobResultPropertiesUnionAsCommandJobResponse(
      CommandJobResponse.fromMap(map),
    ),
    'Pipeline' => GetJobResultPropertiesUnionAsPipelineJobResponse(
      PipelineJobResponse.fromMap(map),
    ),
    'Spark' => GetJobResultPropertiesUnionAsSparkJobResponse(
      SparkJobResponse.fromMap(map),
    ),
    'Sweep' => GetJobResultPropertiesUnionAsSweepJobResponse(
      SweepJobResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetJobResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetJobResultPropertiesUnionAsAutoMLJobResponse(
  final AutoMLJobResponse value,
) extends GetJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'AutoML', ...value.toMap()};
}

final class const GetJobResultPropertiesUnionAsCommandJobResponse(
  final CommandJobResponse value,
) extends GetJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Command', ...value.toMap()};
}

final class const GetJobResultPropertiesUnionAsPipelineJobResponse(
  final PipelineJobResponse value,
) extends GetJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Pipeline', ...value.toMap()};
}

final class const GetJobResultPropertiesUnionAsSparkJobResponse(
  final SparkJobResponse value,
) extends GetJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Spark', ...value.toMap()};
}

final class const GetJobResultPropertiesUnionAsSweepJobResponse(
  final SweepJobResponse value,
) extends GetJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'Sweep', ...value.toMap()};
}
