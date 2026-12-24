// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_workloads_config_dag_processor.dart';
import 'get_environment_config_workloads_config_scheduler.dart';
import 'get_environment_config_workloads_config_triggerer.dart';
import 'get_environment_config_workloads_config_web_server.dart';
import 'get_environment_config_workloads_config_worker.dart';

class const GetEnvironmentConfigWorkloadsConfig({
  /// Configuration for resources used by DAG processor.
  required final pulumi.Input<
    List<GetEnvironmentConfigWorkloadsConfigDagProcessor>
  >
  dagProcessors,

  /// Configuration for resources used by Airflow schedulers.
  required final pulumi.Input<
    List<GetEnvironmentConfigWorkloadsConfigScheduler>
  >
  schedulers,

  /// Configuration for resources used by Airflow triggerers.
  required final pulumi.Input<
    List<GetEnvironmentConfigWorkloadsConfigTriggerer>
  >
  triggerers,

  /// Configuration for resources used by Airflow web server.
  required final pulumi.Input<
    List<GetEnvironmentConfigWorkloadsConfigWebServer>
  >
  webServers,

  /// Configuration for resources used by Airflow workers.
  required final pulumi.Input<List<GetEnvironmentConfigWorkloadsConfigWorker>>
  workers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagProcessors':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfigDagProcessor>,
            List<Map<String, dynamic>>
          >(
            dagProcessors,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfigDagProcessor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedulers':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfigScheduler>,
            List<Map<String, dynamic>>
          >(
            schedulers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfigScheduler,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerers':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfigTriggerer>,
            List<Map<String, dynamic>>
          >(
            triggerers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfigTriggerer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webServers':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfigWebServer>,
            List<Map<String, dynamic>>
          >(
            webServers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfigWebServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workers':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfigWorker>,
            List<Map<String, dynamic>>
          >(
            workers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfigWorker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagProcessors: pulumi.decodeInput(
        map['dagProcessors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfigDagProcessor.fromMap,
        ),
      ),
      schedulers: pulumi.decodeInput(
        map['schedulers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfigScheduler.fromMap,
        ),
      ),
      triggerers: pulumi.decodeInput(
        map['triggerers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfigTriggerer.fromMap,
        ),
      ),
      webServers: pulumi.decodeInput(
        map['webServers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfigWebServer.fromMap,
        ),
      ),
      workers: pulumi.decodeInput(
        map['workers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfigWorker.fromMap,
        ),
      ),
    );
  }
}
