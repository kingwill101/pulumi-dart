// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_source_entity_source_template_data_set_reference.dart';

class const AnalysisSourceEntitySourceTemplate({
  /// ARN of the resource.
  required final pulumi.Input<String> arn,

  /// List of dataset references. See data_set_references.
  required final pulumi.Input<
    List<AnalysisSourceEntitySourceTemplateDataSetReference>
  >
  dataSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'dataSetReferences':
          pulumi.Input.mapInputValue<
            List<AnalysisSourceEntitySourceTemplateDataSetReference>,
            List<Map<String, dynamic>>
          >(
            dataSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisSourceEntitySourceTemplateDataSetReference,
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
          AnalysisSourceEntitySourceTemplateDataSetReference.fromMap,
        ),
      ),
    );
  }
}
