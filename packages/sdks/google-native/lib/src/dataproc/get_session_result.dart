// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_response.dart';
import 'jupyter_config_response.dart';
import 'runtime_config_response.dart';
import 'runtime_info_response.dart';
import 'session_state_history_response.dart';

/// Result data returned by getSession.
class const GetSessionResult({
  /// The time when the session was created.
  final String? createTime,

  /// The email address of the user who created the session.
  final String? creator,

  /// Optional. Environment configuration for the session execution.
  final EnvironmentConfigResponse? environmentConfig,

  /// Optional. Jupyter session config.
  final JupyterConfigResponse? jupyterSession,

  /// Optional. The labels to associate with the session. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a session.
  final Map<String, String>? labels,

  /// The resource name of the session.
  final String? name,

  /// Optional. Runtime configuration for the session execution.
  final RuntimeConfigResponse? runtimeConfig,

  /// Runtime information about session execution.
  final RuntimeInfoResponse? runtimeInfo,

  /// Optional. The session template used by the session.Only resource names, including project ID and location, are valid.Example: * https://www.googleapis.com/compute/v1/projects/[project_id]/locations/[dataproc_region]/sessionTemplates/[template_id] * projects/[project_id]/locations/[dataproc_region]/sessionTemplates/[template_id]The template must be in the same project and Dataproc region as the session.
  final String? sessionTemplate,

  /// A state of the session.
  final String? state,

  /// Historical state information for the session.
  final List<SessionStateHistoryResponse>? stateHistory,

  /// Session state details, such as the failure description if the state is FAILED.
  final String? stateMessage,

  /// The time when the session entered the current state.
  final String? stateTime,

  /// Optional. The email address of the user who owns the session.
  final String? user,

  /// A session UUID (Unique Universal Identifier). The service generates this value when it creates the session.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creator': ?creator,
      'environmentConfig': ?environmentConfig?.toMap(),
      'jupyterSession': ?jupyterSession?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'runtimeConfig': ?runtimeConfig?.toMap(),
      'runtimeInfo': ?runtimeInfo?.toMap(),
      'sessionTemplate': ?sessionTemplate,
      'state': ?state,
      'stateHistory': ?switch (stateHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SessionStateHistoryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'stateMessage': ?stateMessage,
      'stateTime': ?stateTime,
      'user': ?user,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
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
      runtimeInfo: pulumi.decodeNullableObject(
        map['runtimeInfo'],
        RuntimeInfoResponse.fromMap,
      ),
      sessionTemplate: pulumi.decodeOptional(
        map['sessionTemplate'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateHistory: pulumi.decodeOptional(
        map['stateHistory'],
        (value) =>
            pulumi.decodeObjectList(value, SessionStateHistoryResponse.fromMap),
      ),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
