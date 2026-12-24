// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduler_resource_response_composer_v1beta1.dart';
import 'triggerer_resource_response_composer_v1beta1.dart';
import 'web_server_resource_response_composer_v1beta1.dart';
import 'worker_resource_response_composer_v1beta1.dart';

/// The Kubernetes workloads configuration for GKE cluster associated with the Cloud Composer environment. Supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
class const WorkloadsConfigResponseComposerV1beta1({
  /// Optional. Resources used by Airflow schedulers.
  required final pulumi.Input<SchedulerResourceResponseComposerV1beta1>
  scheduler,

  /// Optional. Resources used by Airflow triggerers.
  required final pulumi.Input<TriggererResourceResponseComposerV1beta1>
  triggerer,

  /// Optional. Resources used by Airflow web server.
  required final pulumi.Input<WebServerResourceResponseComposerV1beta1>
  webServer,

  /// Optional. Resources used by Airflow workers.
  required final pulumi.Input<WorkerResourceResponseComposerV1beta1> worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduler':
          pulumi.Input.mapInputValue<
            SchedulerResourceResponseComposerV1beta1,
            Map<String, dynamic>
          >(scheduler, (value) => value.toMap()),
      'triggerer':
          pulumi.Input.mapInputValue<
            TriggererResourceResponseComposerV1beta1,
            Map<String, dynamic>
          >(triggerer, (value) => value.toMap()),
      'webServer':
          pulumi.Input.mapInputValue<
            WebServerResourceResponseComposerV1beta1,
            Map<String, dynamic>
          >(webServer, (value) => value.toMap()),
      'worker':
          pulumi.Input.mapInputValue<
            WorkerResourceResponseComposerV1beta1,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduler: pulumi.decodeObjectInput(
        map['scheduler'],
        SchedulerResourceResponseComposerV1beta1.fromMap,
      ),
      triggerer: pulumi.decodeObjectInput(
        map['triggerer'],
        TriggererResourceResponseComposerV1beta1.fromMap,
      ),
      webServer: pulumi.decodeObjectInput(
        map['webServer'],
        WebServerResourceResponseComposerV1beta1.fromMap,
      ),
      worker: pulumi.decodeObjectInput(
        map['worker'],
        WorkerResourceResponseComposerV1beta1.fromMap,
      ),
    );
  }
}
