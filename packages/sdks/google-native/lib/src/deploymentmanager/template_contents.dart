// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_file.dart';
import 'template_contents_interpreter.dart';

/// Files that make up the template contents of a template type.
class const TemplateContents({
  /// Import files referenced by the main template.
  final pulumi.Input<List<ImportFile>?>? imports,

  /// Which interpreter (python or jinja) should be used during expansion.
  final pulumi.Input<TemplateContentsInterpreter?>? interpreter,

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
            List<ImportFile>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<ImportFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'interpreter':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateContentsInterpreter,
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
        (value) => pulumi.decodeObjectList(value, ImportFile.fromMap),
      ),
      interpreter: pulumi.decodeEnumOptionalInput(
        map['interpreter'],
        TemplateContentsInterpreter.fromValue,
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
