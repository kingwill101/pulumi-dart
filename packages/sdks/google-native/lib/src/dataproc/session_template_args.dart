// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config.dart';
import 'jupyter_config.dart';
import 'runtime_config.dart';

/// {@template pulumi_dataproc_v1_session_template_args_doc}
/// The set of arguments for SessionTemplate.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_session_template_args_doc}
class const SessionTemplateArgs({
  /// Optional. Brief description of the template.
  final pulumi.Input<String?>? description,

  /// Optional. Environment configuration for session execution.
  final pulumi.Input<EnvironmentConfig?>? environmentConfig,

  /// Optional. Jupyter session config.
  final pulumi.Input<JupyterConfig?>? jupyterSession,

  /// Optional. Labels to associate with sessions created using this template. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty, but, if present, must contain 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a session.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The resource name of the session template.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. Runtime configuration for session execution.
  final pulumi.Input<RuntimeConfig?>? runtimeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfig,
            Map<String, dynamic>
          >(environmentConfig, (value) => value.toMap()),
      'jupyterSession':
          ?pulumi.Input.mapOptionalInputValue<
            JupyterConfig,
            Map<String, dynamic>
          >(jupyterSession, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'runtimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentConfig: pulumi.decodeOptionalObjectInput(
        map['environmentConfig'],
        EnvironmentConfig.fromMap,
      ),
      jupyterSession: pulumi.decodeOptionalObjectInput(
        map['jupyterSession'],
        JupyterConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runtimeConfig: pulumi.decodeOptionalObjectInput(
        map['runtimeConfig'],
        RuntimeConfig.fromMap,
      ),
    );
  }
}
