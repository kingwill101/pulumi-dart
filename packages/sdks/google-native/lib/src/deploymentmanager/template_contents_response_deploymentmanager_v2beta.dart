// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_file_response_deploymentmanager_v2beta.dart';

/// Files that make up the template contents of a template type.
class const TemplateContentsResponseDeploymentmanagerV2beta({
  /// Import files referenced by the main template.
  required final pulumi.Input<List<ImportFileResponseDeploymentmanagerV2beta>>
  imports,

  /// Which interpreter (python or jinja) should be used during expansion.
  required final pulumi.Input<String> interpreter,

  /// The filename of the mainTemplate
  required final pulumi.Input<String> mainTemplate,

  /// The contents of the template schema.
  required final pulumi.Input<String> schema,

  /// The contents of the main template file.
  required final pulumi.Input<String> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imports':
          pulumi.Input.mapInputValue<
            List<ImportFileResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  ImportFileResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interpreter': interpreter,
      'mainTemplate': mainTemplate,
      'schema': schema,
      'template': template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imports: pulumi.decodeInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportFileResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      interpreter: pulumi.decodeInput(map['interpreter'], pulumi.decodeString),
      mainTemplate: pulumi.decodeInput(
        map['mainTemplate'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      template: pulumi.decodeInput(map['template'], pulumi.decodeString),
    );
  }
}
