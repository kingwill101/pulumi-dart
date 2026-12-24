// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_workloads_config_dag_processor.dart';
import 'environment_config_workloads_config_scheduler.dart';
import 'environment_config_workloads_config_triggerer.dart';
import 'environment_config_workloads_config_web_server.dart';
import 'environment_config_workloads_config_worker.dart';

class const EnvironmentConfigWorkloadsConfig({
  /// Configuration for resources used by DAG processor.
  final pulumi.Input<EnvironmentConfigWorkloadsConfigDagProcessor?>?
  dagProcessor,

  /// Configuration for resources used by Airflow schedulers.
  final pulumi.Input<EnvironmentConfigWorkloadsConfigScheduler?>? scheduler,

  /// Configuration for resources used by Airflow triggerers.
  final pulumi.Input<EnvironmentConfigWorkloadsConfigTriggerer?>? triggerer,

  /// Configuration for resources used by Airflow web server.
  final pulumi.Input<EnvironmentConfigWorkloadsConfigWebServer?>? webServer,

  /// Configuration for resources used by Airflow workers.
  final pulumi.Input<EnvironmentConfigWorkloadsConfigWorker?>? worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagProcessor':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigWorkloadsConfigDagProcessor,
            Map<String, dynamic>
          >(dagProcessor, (value) => value.toMap()),
      'scheduler':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigWorkloadsConfigScheduler,
            Map<String, dynamic>
          >(scheduler, (value) => value.toMap()),
      'triggerer':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigWorkloadsConfigTriggerer,
            Map<String, dynamic>
          >(triggerer, (value) => value.toMap()),
      'webServer':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigWorkloadsConfigWebServer,
            Map<String, dynamic>
          >(webServer, (value) => value.toMap()),
      'worker':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigWorkloadsConfigWorker,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagProcessor: pulumi.decodeOptionalObjectInput(
        map['dagProcessor'],
        EnvironmentConfigWorkloadsConfigDagProcessor.fromMap,
      ),
      scheduler: pulumi.decodeOptionalObjectInput(
        map['scheduler'],
        EnvironmentConfigWorkloadsConfigScheduler.fromMap,
      ),
      triggerer: pulumi.decodeOptionalObjectInput(
        map['triggerer'],
        EnvironmentConfigWorkloadsConfigTriggerer.fromMap,
      ),
      webServer: pulumi.decodeOptionalObjectInput(
        map['webServer'],
        EnvironmentConfigWorkloadsConfigWebServer.fromMap,
      ),
      worker: pulumi.decodeOptionalObjectInput(
        map['worker'],
        EnvironmentConfigWorkloadsConfigWorker.fromMap,
      ),
    );
  }
}
