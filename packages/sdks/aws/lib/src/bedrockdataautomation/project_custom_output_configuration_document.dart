// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_custom_output_configuration_document_fallback_blueprint.dart';

class const ProjectCustomOutputConfigurationDocument({
  /// Blueprint to use when no other blueprint matches a document. Can be specified multiple times. See `blueprint` and `fallbackBlueprint` Block below.
  final pulumi.Input<
    List<ProjectCustomOutputConfigurationDocumentFallbackBlueprint>?
  >?
  fallbackBlueprints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackBlueprints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectCustomOutputConfigurationDocumentFallbackBlueprint>,
            List<Map<String, dynamic>>
          >(
            fallbackBlueprints,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectCustomOutputConfigurationDocumentFallbackBlueprint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackBlueprints: pulumi.decodeOptionalInput(
        map['fallbackBlueprints'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectCustomOutputConfigurationDocumentFallbackBlueprint.fromMap,
        ),
      ),
    );
  }
}
