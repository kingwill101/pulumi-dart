// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response.dart';

/// All metadata of most recent monitoring pipelines.
class const GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadataResponse({
  /// The time that most recent monitoring pipelines that is related to this run.
  required final pulumi.Input<String> runTime,

  /// The status of the most recent monitoring pipeline.
  required final pulumi.Input<GoogleRpcStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runTime': runTime,
      'status':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runTime: pulumi.decodeInput(map['runTime'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        GoogleRpcStatusResponse.fromMap,
      ),
    );
  }
}
