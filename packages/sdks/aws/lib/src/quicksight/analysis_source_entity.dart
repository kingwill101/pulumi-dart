// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_source_entity_source_template.dart';

class const AnalysisSourceEntity({
  /// Source template. See source_template.
  final pulumi.Input<AnalysisSourceEntitySourceTemplate?>? sourceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisSourceEntitySourceTemplate,
            Map<String, dynamic>
          >(sourceTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTemplate: pulumi.decodeOptionalObjectInput(
        map['sourceTemplate'],
        AnalysisSourceEntitySourceTemplate.fromMap,
      ),
    );
  }
}
