// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_source_entity_source_template_data_set_reference.dart';

class const DashboardSourceEntitySourceTemplate({
  /// ARN of the resource.
  required final pulumi.Input<String> arn,

  /// List of dataset references. See `dataSetReferences`.
  required final pulumi.Input<
    List<DashboardSourceEntitySourceTemplateDataSetReference>
  >
  dataSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'dataSetReferences':
          pulumi.Input.mapInputValue<
            List<DashboardSourceEntitySourceTemplateDataSetReference>,
            List<Map<String, dynamic>>
          >(
            dataSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardSourceEntitySourceTemplateDataSetReference,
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
          DashboardSourceEntitySourceTemplateDataSetReference.fromMap,
        ),
      ),
    );
  }
}
