// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_entity_type_entity_response.dart';

/// Result data returned by getSessionEntityType.
class const GetSessionEntityTypeDialogflowV3beta1Result({
  /// The collection of entities to override or supplement the custom entity type.
  final List<GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse>? entities,

  /// Indicates whether the additional data should override or supplement the custom entity type definition.
  final String? entityOverrideMode,

  /// The unique identifier of the session entity type. Format: `projects//locations//agents//sessions//entityTypes/` or `projects//locations//agents//environments//sessions//entityTypes/`. If `Environment ID` is not specified, we assume default 'draft' environment.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entities': ?switch (entities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse,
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
          GoogleCloudDialogflowCxV3beta1EntityTypeEntityResponse.fromMap,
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
