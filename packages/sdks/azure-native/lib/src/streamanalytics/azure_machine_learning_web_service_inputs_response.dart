// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_input_column_response.dart';

/// The inputs for the Azure Machine Learning web service endpoint.
class const AzureMachineLearningWebServiceInputsResponse({
  /// A list of input columns for the Azure Machine Learning web service endpoint.
  final pulumi.Input<List<AzureMachineLearningWebServiceInputColumnResponse>?>?
  columnNames,

  /// The name of the input. This is the name provided while authoring the endpoint.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureMachineLearningWebServiceInputColumnResponse>,
            List<Map<String, dynamic>>
          >(
            columnNames,
            (value) =>
                pulumi.Input.encodeList<
                  AzureMachineLearningWebServiceInputColumnResponse,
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
          AzureMachineLearningWebServiceInputColumnResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
