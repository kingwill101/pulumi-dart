import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_build_request_response.dart';
import 'encoded_task_run_request_response.dart';
import 'file_task_run_request_response.dart';
import 'identity_properties_response.dart';
import 'run_response.dart';
import 'system_data_response.dart';
import 'task_run_request_response.dart';

/// Result data returned by getTaskRun.
class const GetTaskRunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// How the run should be forced to rerun even if the run request configuration has not changed
  final String? forceUpdateTag,

  /// The resource ID.
  final String? id,

  /// Identity for the resource.
  final IdentityPropertiesResponse? identity,

  /// The location of the resource
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The provisioning state of this task run
  final String? provisioningState,

  /// The request (parameters) for the run
  final dynamic runRequest,

  /// The result of this task run
  final RunResponse? runResult,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  /// Typed view of [runRequest].
  GetTaskRunResultRunRequestUnion? get runRequestValue => pulumi.decodeOptional(
    runRequest,
    GetTaskRunResultRunRequestUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'runRequest': ?runRequest,
      'runResult': ?runResult?.toMap(),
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
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runRequest: pulumi.decodeOptional(map['runRequest'], (value) => value),
      runResult: pulumi.decodeNullableObject(
        map['runResult'],
        RunResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetTaskRunResultRunRequestUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetTaskRunResultRunRequestUnion item => item,
    DockerBuildRequestResponse item =>
      GetTaskRunResultRunRequestUnionAsDockerBuildRequestResponse(item),
    EncodedTaskRunRequestResponse item =>
      GetTaskRunResultRunRequestUnionAsEncodedTaskRunRequestResponse(item),
    FileTaskRunRequestResponse item =>
      GetTaskRunResultRunRequestUnionAsFileTaskRunRequestResponse(item),
    TaskRunRequestResponse item =>
      GetTaskRunResultRunRequestUnionAsTaskRunRequestResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetTaskRunResultRunRequestUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetTaskRunResultRunRequestUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'DockerBuildRequest' =>
      GetTaskRunResultRunRequestUnionAsDockerBuildRequestResponse(
        DockerBuildRequestResponse.fromMap(map),
      ),
    'EncodedTaskRunRequest' =>
      GetTaskRunResultRunRequestUnionAsEncodedTaskRunRequestResponse(
        EncodedTaskRunRequestResponse.fromMap(map),
      ),
    'FileTaskRunRequest' =>
      GetTaskRunResultRunRequestUnionAsFileTaskRunRequestResponse(
        FileTaskRunRequestResponse.fromMap(map),
      ),
    'TaskRunRequest' => GetTaskRunResultRunRequestUnionAsTaskRunRequestResponse(
      TaskRunRequestResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetTaskRunResultRunRequestUnion discriminator',
    ),
  };
}

final class const GetTaskRunResultRunRequestUnionAsDockerBuildRequestResponse(
  final DockerBuildRequestResponse value,
) extends GetTaskRunResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DockerBuildRequest',
    ...value.toMap(),
  };
}

final class const GetTaskRunResultRunRequestUnionAsEncodedTaskRunRequestResponse(
  final EncodedTaskRunRequestResponse value,
) extends GetTaskRunResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'EncodedTaskRunRequest',
    ...value.toMap(),
  };
}

final class const GetTaskRunResultRunRequestUnionAsFileTaskRunRequestResponse(
  final FileTaskRunRequestResponse value,
) extends GetTaskRunResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileTaskRunRequest',
    ...value.toMap(),
  };
}

final class const GetTaskRunResultRunRequestUnionAsTaskRunRequestResponse(
  final TaskRunRequestResponse value,
) extends GetTaskRunResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TaskRunRequest', ...value.toMap()};
}
