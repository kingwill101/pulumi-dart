// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_entity_type_entity_response.dart';

/// Result data returned by getSessionEntityType.
class const GetSessionEntityTypeDialogflowV2beta1Result({
  /// The collection of entities associated with this session entity type.
  final List<GoogleCloudDialogflowV2beta1EntityTypeEntityResponse>? entities,

  /// Indicates whether the additional data should override or supplement the custom entity type definition.
  final String? entityOverrideMode,

  /// The unique identifier of this session entity type. Supported formats: - `projects//agent/sessions//entityTypes/` - `projects//locations//agent/sessions//entityTypes/` - `projects//agent/environments//users//sessions//entityTypes/` - `projects//locations//agent/environments/ /users//sessions//entityTypes/` If `Location ID` is not specified we assume default 'us' location. If `Environment ID` is not specified, we assume default 'draft' environment. If `User ID` is not specified, we assume default '-' user. `` must be the display name of an existing entity type in the same agent that will be overridden or supplemented.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entities': ?switch (entities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1EntityTypeEntityResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'entityOverrideMode': ?entityOverrideMode,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entities: pulumi.decodeOptional(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1EntityTypeEntityResponse.fromMap,
        ),
      ),
      entityOverrideMode: pulumi.decodeOptional(
        map['entityOverrideMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
