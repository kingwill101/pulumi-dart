// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_custom_output_configuration_blueprint.dart';
import 'project_custom_output_configuration_document.dart';

class const ProjectCustomOutputConfiguration({
  /// Blueprint to use for custom output. Can be specified multiple times. See `blueprint` and `fallbackBlueprint` Block below.
  final pulumi.Input<List<ProjectCustomOutputConfigurationBlueprint>?>?
  blueprints,

  /// Custom output settings for documents. See `custom_output_configuration.document` Block below.
  final pulumi.Input<ProjectCustomOutputConfigurationDocument?>? document,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectCustomOutputConfigurationBlueprint>,
            List<Map<String, dynamic>>
          >(
            blueprints,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectCustomOutputConfigurationBlueprint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'document':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectCustomOutputConfigurationDocument,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprints: pulumi.decodeOptionalInput(
        map['blueprints'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectCustomOutputConfigurationBlueprint.fromMap,
        ),
      ),
      document: pulumi.decodeOptionalObjectInput(
        map['document'],
        ProjectCustomOutputConfigurationDocument.fromMap,
      ),
    );
  }
}
