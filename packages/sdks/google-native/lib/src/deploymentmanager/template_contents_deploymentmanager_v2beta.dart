// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_file_deploymentmanager_v2beta.dart';
import 'template_contents_interpreter_deploymentmanager_v2beta.dart';

/// Files that make up the template contents of a template type.
class const TemplateContentsDeploymentmanagerV2beta({
  /// Import files referenced by the main template.
  final pulumi.Input<List<ImportFileDeploymentmanagerV2beta>?>? imports,

  /// Which interpreter (python or jinja) should be used during expansion.
  final pulumi.Input<TemplateContentsInterpreterDeploymentmanagerV2beta?>?
  interpreter,

  /// The filename of the mainTemplate
  final pulumi.Input<String?>? mainTemplate,

  /// The contents of the template schema.
  final pulumi.Input<String?>? schema,

  /// The contents of the main template file.
  final pulumi.Input<String?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportFileDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  ImportFileDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interpreter':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateContentsInterpreterDeploymentmanagerV2beta,
            String
          >(interpreter, (value) => value.wireValue),
      'mainTemplate': ?mainTemplate,
      'schema': ?schema,
      'template': ?template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imports: pulumi.decodeOptionalInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportFileDeploymentmanagerV2beta.fromMap,
        ),
      ),
      interpreter: pulumi.decodeEnumOptionalInput(
        map['interpreter'],
        TemplateContentsInterpreterDeploymentmanagerV2beta.fromValue,
      ),
      mainTemplate: pulumi.decodeOptionalInput(
        map['mainTemplate'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      template: pulumi.decodeOptionalInput(
        map['template'],
        pulumi.decodeString,
      ),
    );
  }
}
