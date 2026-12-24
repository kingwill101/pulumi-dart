// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduler_resource.dart';
import 'triggerer_resource.dart';
import 'web_server_resource.dart';
import 'worker_resource.dart';

/// The Kubernetes workloads configuration for GKE cluster associated with the Cloud Composer environment. Supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
class const WorkloadsConfig({
  /// Optional. Resources used by Airflow schedulers.
  final pulumi.Input<SchedulerResource?>? scheduler,

  /// Optional. Resources used by Airflow triggerers.
  final pulumi.Input<TriggererResource?>? triggerer,

  /// Optional. Resources used by Airflow web server.
  final pulumi.Input<WebServerResource?>? webServer,

  /// Optional. Resources used by Airflow workers.
  final pulumi.Input<WorkerResource?>? worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduler':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulerResource,
            Map<String, dynamic>
          >(scheduler, (value) => value.toMap()),
      'triggerer':
          ?pulumi.Input.mapOptionalInputValue<
            TriggererResource,
            Map<String, dynamic>
          >(triggerer, (value) => value.toMap()),
      'webServer':
          ?pulumi.Input.mapOptionalInputValue<
            WebServerResource,
            Map<String, dynamic>
          >(webServer, (value) => value.toMap()),
      'worker':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerResource,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduler: pulumi.decodeOptionalObjectInput(
        map['scheduler'],
        SchedulerResource.fromMap,
      ),
      triggerer: pulumi.decodeOptionalObjectInput(
        map['triggerer'],
        TriggererResource.fromMap,
      ),
      webServer: pulumi.decodeOptionalObjectInput(
        map['webServer'],
        WebServerResource.fromMap,
      ),
      worker: pulumi.decodeOptionalObjectInput(
        map['worker'],
        WorkerResource.fromMap,
      ),
    );
  }
}
