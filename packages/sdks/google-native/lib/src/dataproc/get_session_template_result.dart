// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_response.dart';
import 'jupyter_config_response.dart';
import 'runtime_config_response.dart';

/// Result data returned by getSessionTemplate.
class const GetSessionTemplateResult({
  /// The time when the template was created.
  final String? createTime,

  /// The email address of the user who created the template.
  final String? creator,

  /// Optional. Brief description of the template.
  final String? description,

  /// Optional. Environment configuration for session execution.
  final EnvironmentConfigResponse? environmentConfig,

  /// Optional. Jupyter session config.
  final JupyterConfigResponse? jupyterSession,

  /// Optional. Labels to associate with sessions created using this template. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty, but, if present, must contain 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a session.
  final Map<String, String>? labels,

  /// The resource name of the session template.
  final String? name,

  /// Optional. Runtime configuration for session execution.
  final RuntimeConfigResponse? runtimeConfig,

  /// The time the template was last updated.
  final String? updateTime,

  /// A session template UUID (Unique Universal Identifier). The service generates this value when it creates the session template.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creator': ?creator,
      'description': ?description,
      'environmentConfig': ?environmentConfig?.toMap(),
      'jupyterSession': ?jupyterSession?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'runtimeConfig': ?runtimeConfig?.toMap(),
      'updateTime': ?updateTime,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      environmentConfig: pulumi.decodeNullableObject(
        map['environmentConfig'],
        EnvironmentConfigResponse.fromMap,
      ),
      jupyterSession: pulumi.decodeNullableObject(
        map['jupyterSession'],
        JupyterConfigResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      runtimeConfig: pulumi.decodeNullableObject(
        map['runtimeConfig'],
        RuntimeConfigResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
