// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_type_label_entry.dart';
import 'template_contents.dart';

/// {@template pulumi_deploymentmanager_alpha_composite_type_args_doc}
/// The set of arguments for CompositeType.
/// {@endtemplate}
/// {@macro pulumi_deploymentmanager_alpha_composite_type_args_doc}
class const CompositeTypeArgs({
  /// An optional textual description of the resource; provided by the client when the resource is created.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? id,

  /// Map of labels; provided by the client when the resource is created or updated. Specifically: Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `[a-z]([-a-z0-9]*[a-z0-9])?` Label values must be between 0 and 63 characters long and must conform to the regular expression `([a-z]([-a-z0-9]*[a-z0-9])?)?`.
  final pulumi.Input<List<CompositeTypeLabelEntry>?>? labels,

  /// Name of the composite type, must follow the expression: `[a-z]([-a-z0-9_.]{0,61}[a-z0-9])?`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Files for the template type.
  final pulumi.Input<TemplateContents?>? templateContents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompositeTypeLabelEntry>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  CompositeTypeLabelEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'templateContents':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateContents,
            Map<String, dynamic>
          >(templateContents, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, CompositeTypeLabelEntry.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      templateContents: pulumi.decodeOptionalObjectInput(
        map['templateContents'],
        TemplateContents.fromMap,
      ),
    );
  }
}
