// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_input_column.dart';

/// The inputs for the Azure Machine Learning web service endpoint.
class const AzureMachineLearningWebServiceInputs({
  /// A list of input columns for the Azure Machine Learning web service endpoint.
  final pulumi.Input<List<AzureMachineLearningWebServiceInputColumn>?>?
  columnNames,

  /// The name of the input. This is the name provided while authoring the endpoint.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureMachineLearningWebServiceInputColumn>,
            List<Map<String, dynamic>>
          >(
            columnNames,
            (value) =>
                pulumi.Input.encodeList<
                  AzureMachineLearningWebServiceInputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnNames: pulumi.decodeOptionalInput(
        map['columnNames'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureMachineLearningWebServiceInputColumn.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
