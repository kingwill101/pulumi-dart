// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_entity_type_entity.dart';
import 'session_entity_type_entity_override_mode.dart';

/// {@template pulumi_dialogflow_v2_session_entity_type_args_doc}
/// The set of arguments for SessionEntityType.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2_session_entity_type_args_doc}
class const SessionEntityTypeArgs({
  /// The collection of entities associated with this session entity type.
  required final pulumi.Input<List<GoogleCloudDialogflowV2EntityTypeEntity>>
  entities,

  /// Indicates whether the additional data should override or supplement the custom entity type definition.
  required final pulumi.Input<SessionEntityTypeEntityOverrideMode>
  entityOverrideMode,
  required final pulumi.Input<String> environmentId,
  final pulumi.Input<String?>? location,

  /// The unique identifier of this session entity type. Format: `projects//agent/sessions//entityTypes/`, or `projects//agent/environments//users//sessions//entityTypes/`. If `Environment ID` is not specified, we assume default 'draft' environment. If `User ID` is not specified, we assume default '-' user. `` must be the display name of an existing entity type in the same agent that will be overridden or supplemented.
  required final pulumi.Input<String> name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sessionId,
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entities':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2EntityTypeEntity>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2EntityTypeEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entityOverrideMode':
          pulumi.Input.mapInputValue<
            SessionEntityTypeEntityOverrideMode,
            String
          >(entityOverrideMode, (value) => value.wireValue),
      'environmentId': environmentId,
      'location': ?location,
      'name': name,
      'project': ?project,
      'sessionId': sessionId,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entities: pulumi.decodeInput(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2EntityTypeEntity.fromMap,
        ),
      ),
      entityOverrideMode: pulumi.decodeEnumInput(
        map['entityOverrideMode'],
        SessionEntityTypeEntityOverrideMode.fromValue,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
