// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_source_entity_source_analysis_data_set_reference.dart';

class const TemplateSourceEntitySourceAnalysis({
  /// ARN of the resource.
  required final pulumi.Input<String> arn,

  /// List of dataset references used as placeholders in the template. See `dataSetReferences` Block.
  required final pulumi.Input<
    List<TemplateSourceEntitySourceAnalysisDataSetReference>
  >
  dataSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'dataSetReferences':
          pulumi.Input.mapInputValue<
            List<TemplateSourceEntitySourceAnalysisDataSetReference>,
            List<Map<String, dynamic>>
          >(
            dataSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  TemplateSourceEntitySourceAnalysisDataSetReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      dataSetReferences: pulumi.decodeInput(
        map['dataSetReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          TemplateSourceEntitySourceAnalysisDataSetReference.fromMap,
        ),
      ),
    );
  }
}
