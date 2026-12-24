// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_source_entity_source_analysis.dart';
import 'template_source_entity_source_template.dart';

class const TemplateSourceEntity({
  /// Source analysis, if it is based on an analysis. Only one of `sourceAnalysis` or `sourceTemplate` should be configured. See `sourceAnalysis` Block.
  final pulumi.Input<TemplateSourceEntitySourceAnalysis?>? sourceAnalysis,

  /// Source template, if it is based on a template. Only one of `sourceAnalysis` or `sourceTemplate` should be configured. See `sourceTemplate` Block.
  final pulumi.Input<TemplateSourceEntitySourceTemplate?>? sourceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateSourceEntitySourceAnalysis,
            Map<String, dynamic>
          >(sourceAnalysis, (value) => value.toMap()),
      'sourceTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateSourceEntitySourceTemplate,
            Map<String, dynamic>
          >(sourceTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceAnalysis: pulumi.decodeOptionalObjectInput(
        map['sourceAnalysis'],
        TemplateSourceEntitySourceAnalysis.fromMap,
      ),
      sourceTemplate: pulumi.decodeOptionalObjectInput(
        map['sourceTemplate'],
        TemplateSourceEntitySourceTemplate.fromMap,
      ),
    );
  }
}
