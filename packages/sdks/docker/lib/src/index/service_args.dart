// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_auth.dart';
import 'service_converge_config.dart';
import 'service_endpoint_spec.dart';
import 'service_label.dart';
import 'service_mode.dart';
import 'service_rollback_config.dart';
import 'service_task_spec.dart';
import 'service_update_config.dart';

/// {@template pulumi_index_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_index_service_service_args_doc}
class const ServiceArgs({
  /// Configuration for the authentication for pulling the images of the service
  final pulumi.Input<ServiceAuth?>? auth,

  /// A configuration to ensure that a service converges aka reaches the desired that of all task up and running
  final pulumi.Input<ServiceConvergeConfig?>? convergeConfig,

  /// Properties that can be configured to access and load balance a service
  final pulumi.Input<ServiceEndpointSpec?>? endpointSpec,

  /// User-defined key/value metadata
  final pulumi.Input<List<ServiceLabel>?>? labels,

  /// Scheduling mode for the service
  final pulumi.Input<ServiceMode?>? mode,

  /// Name of the service
  final pulumi.Input<String?>? name,

  /// Specification for the rollback strategy of the service
  final pulumi.Input<ServiceRollbackConfig?>? rollbackConfig,

  /// User modifiable task configuration
  required final pulumi.Input<ServiceTaskSpec> taskSpec,

  /// Specification for the update strategy of the service
  final pulumi.Input<ServiceUpdateConfig?>? updateConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'convergeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConvergeConfig,
            Map<String, dynamic>
          >(convergeConfig, (value) => value.toMap()),
      'endpointSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceEndpointSpec,
            Map<String, dynamic>
          >(endpointSpec, (value) => value.toMap()),
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<ServiceLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMode,
            Map<String, dynamic>
          >(mode, (value) => value.toMap()),
      'name': ?name,
      'rollbackConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceRollbackConfig,
            Map<String, dynamic>
          >(rollbackConfig, (value) => value.toMap()),
      'taskSpec':
          pulumi.Input.mapInputValue<ServiceTaskSpec, Map<String, dynamic>>(
            taskSpec,
            (value) => value.toMap(),
          ),
      'updateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceUpdateConfig,
            Map<String, dynamic>
          >(updateConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(map['auth'], ServiceAuth.fromMap),
      convergeConfig: pulumi.decodeOptionalObjectInput(
        map['convergeConfig'],
        ServiceConvergeConfig.fromMap,
      ),
      endpointSpec: pulumi.decodeOptionalObjectInput(
        map['endpointSpec'],
        ServiceEndpointSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, ServiceLabel.fromMap),
      ),
      mode: pulumi.decodeOptionalObjectInput(map['mode'], ServiceMode.fromMap),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rollbackConfig: pulumi.decodeOptionalObjectInput(
        map['rollbackConfig'],
        ServiceRollbackConfig.fromMap,
      ),
      taskSpec: pulumi.decodeObjectInput(
        map['taskSpec'],
        ServiceTaskSpec.fromMap,
      ),
      updateConfig: pulumi.decodeOptionalObjectInput(
        map['updateConfig'],
        ServiceUpdateConfig.fromMap,
      ),
    );
  }
}
