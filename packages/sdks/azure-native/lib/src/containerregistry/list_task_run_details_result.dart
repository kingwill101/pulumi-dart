import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_build_request_response.dart';
import 'encoded_task_run_request_response.dart';
import 'file_task_run_request_response.dart';
import 'identity_properties_response.dart';
import 'run_response.dart';
import 'system_data_response.dart';
import 'task_run_request_response.dart';

/// Result data returned by listTaskRunDetails.
class const ListTaskRunDetailsResult({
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
  ListTaskRunDetailsResultRunRequestUnion? get runRequestValue =>
      pulumi.decodeOptional(
        runRequest,
        ListTaskRunDetailsResultRunRequestUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
sealed class ListTaskRunDetailsResultRunRequestUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListTaskRunDetailsResultRunRequestUnion item => item,
    DockerBuildRequestResponse item =>
      ListTaskRunDetailsResultRunRequestUnionAsDockerBuildRequestResponse(item),
    EncodedTaskRunRequestResponse item =>
      ListTaskRunDetailsResultRunRequestUnionAsEncodedTaskRunRequestResponse(
        item,
      ),
    FileTaskRunRequestResponse item =>
      ListTaskRunDetailsResultRunRequestUnionAsFileTaskRunRequestResponse(item),
    TaskRunRequestResponse item =>
      ListTaskRunDetailsResultRunRequestUnionAsTaskRunRequestResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ListTaskRunDetailsResultRunRequestUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListTaskRunDetailsResultRunRequestUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'DockerBuildRequest' =>
      ListTaskRunDetailsResultRunRequestUnionAsDockerBuildRequestResponse(
        DockerBuildRequestResponse.fromMap(map),
      ),
    'EncodedTaskRunRequest' =>
      ListTaskRunDetailsResultRunRequestUnionAsEncodedTaskRunRequestResponse(
        EncodedTaskRunRequestResponse.fromMap(map),
      ),
    'FileTaskRunRequest' =>
      ListTaskRunDetailsResultRunRequestUnionAsFileTaskRunRequestResponse(
        FileTaskRunRequestResponse.fromMap(map),
      ),
    'TaskRunRequest' =>
      ListTaskRunDetailsResultRunRequestUnionAsTaskRunRequestResponse(
        TaskRunRequestResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListTaskRunDetailsResultRunRequestUnion discriminator',
    ),
  };
}

final class const ListTaskRunDetailsResultRunRequestUnionAsDockerBuildRequestResponse(
  final DockerBuildRequestResponse value,
) extends ListTaskRunDetailsResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DockerBuildRequest',
    ...value.toMap(),
  };
}

final class const ListTaskRunDetailsResultRunRequestUnionAsEncodedTaskRunRequestResponse(
  final EncodedTaskRunRequestResponse value,
) extends ListTaskRunDetailsResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'EncodedTaskRunRequest',
    ...value.toMap(),
  };
}

final class const ListTaskRunDetailsResultRunRequestUnionAsFileTaskRunRequestResponse(
  final FileTaskRunRequestResponse value,
) extends ListTaskRunDetailsResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileTaskRunRequest',
    ...value.toMap(),
  };
}

final class const ListTaskRunDetailsResultRunRequestUnionAsTaskRunRequestResponse(
  final TaskRunRequestResponse value,
) extends ListTaskRunDetailsResultRunRequestUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TaskRunRequest', ...value.toMap()};
}
