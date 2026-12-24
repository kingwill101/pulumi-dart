// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_entity_type_entity.dart';
import 'session_entity_type_entity_override_mode_dialogflow_v3beta1.dart';

/// {@template pulumi_dialogflow_v3beta1_session_entity_type_dialogflow_v3beta1_args_doc}
/// The set of arguments for SessionEntityType.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_session_entity_type_dialogflow_v3beta1_args_doc}
class const SessionEntityTypeDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// The collection of entities to override or supplement the custom entity type.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1EntityTypeEntity>
  >
  entities,

  /// Indicates whether the additional data should override or supplement the custom entity type definition.
  required final pulumi.Input<
    SessionEntityTypeEntityOverrideModeDialogflowV3beta1
  >
  entityOverrideMode,
  required final pulumi.Input<String> environmentId,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the session entity type. Format: `projects//locations//agents//sessions//entityTypes/` or `projects//locations//agents//environments//sessions//entityTypes/`. If `Environment ID` is not specified, we assume default 'draft' environment.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sessionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'entities':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1EntityTypeEntity>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1EntityTypeEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entityOverrideMode':
          pulumi.Input.mapInputValue<
            SessionEntityTypeEntityOverrideModeDialogflowV3beta1,
            String
          >(entityOverrideMode, (value) => value.wireValue),
      'environmentId': environmentId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'sessionId': sessionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      entities: pulumi.decodeInput(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EntityTypeEntity.fromMap,
        ),
      ),
      entityOverrideMode: pulumi.decodeEnumInput(
        map['entityOverrideMode'],
        SessionEntityTypeEntityOverrideModeDialogflowV3beta1.fromValue,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
    );
  }
}
