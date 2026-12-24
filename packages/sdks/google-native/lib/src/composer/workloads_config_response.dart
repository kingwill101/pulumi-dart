// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduler_resource_response.dart';
import 'triggerer_resource_response.dart';
import 'web_server_resource_response.dart';
import 'worker_resource_response.dart';

/// The Kubernetes workloads configuration for GKE cluster associated with the Cloud Composer environment. Supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
class const WorkloadsConfigResponse({
  /// Optional. Resources used by Airflow schedulers.
  required final pulumi.Input<SchedulerResourceResponse> scheduler,

  /// Optional. Resources used by Airflow triggerers.
  required final pulumi.Input<TriggererResourceResponse> triggerer,

  /// Optional. Resources used by Airflow web server.
  required final pulumi.Input<WebServerResourceResponse> webServer,

  /// Optional. Resources used by Airflow workers.
  required final pulumi.Input<WorkerResourceResponse> worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduler':
          pulumi.Input.mapInputValue<
            SchedulerResourceResponse,
            Map<String, dynamic>
          >(scheduler, (value) => value.toMap()),
      'triggerer':
          pulumi.Input.mapInputValue<
            TriggererResourceResponse,
            Map<String, dynamic>
          >(triggerer, (value) => value.toMap()),
      'webServer':
          pulumi.Input.mapInputValue<
            WebServerResourceResponse,
            Map<String, dynamic>
          >(webServer, (value) => value.toMap()),
      'worker':
          pulumi.Input.mapInputValue<
            WorkerResourceResponse,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduler: pulumi.decodeObjectInput(
        map['scheduler'],
        SchedulerResourceResponse.fromMap,
      ),
      triggerer: pulumi.decodeObjectInput(
        map['triggerer'],
        TriggererResourceResponse.fromMap,
      ),
      webServer: pulumi.decodeObjectInput(
        map['webServer'],
        WebServerResourceResponse.fromMap,
      ),
      worker: pulumi.decodeObjectInput(
        map['worker'],
        WorkerResourceResponse.fromMap,
      ),
    );
  }
}
