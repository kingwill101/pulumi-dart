// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_inputs_response.dart';
import 'azure_machine_learning_web_service_output_column_response.dart';

/// The binding to an Azure Machine Learning web service.
class const AzureMachineLearningWebServiceFunctionBindingResponse({
  /// The API key used to authenticate with Request-Response endpoint.
  final pulumi.Input<String?>? apiKey,

  /// Number between 1 and 10000 describing maximum number of rows for every Azure ML RRS execute request. Default is 1000.
  final pulumi.Input<int?>? batchSize,

  /// The Request-Response execute endpoint of the Azure Machine Learning web service. Find out more here: https://docs.microsoft.com/en-us/azure/machine-learning/machine-learning-consume-web-services#request-response-service-rrs
  final pulumi.Input<String?>? endpoint,

  /// The inputs for the Azure Machine Learning web service endpoint.
  final pulumi.Input<AzureMachineLearningWebServiceInputsResponse?>? inputs,

  /// A list of outputs from the Azure Machine Learning web service endpoint execution.
  final pulumi.Input<List<AzureMachineLearningWebServiceOutputColumnResponse>?>?
  outputs,

  /// Indicates the function binding type.
  /// Expected value is 'Microsoft.MachineLearning/WebService'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'batchSize': ?batchSize,
      'endpoint': ?endpoint,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMachineLearningWebServiceInputsResponse,
            Map<String, dynamic>
          >(inputs, (value) => value.toMap()),
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureMachineLearningWebServiceOutputColumnResponse>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  AzureMachineLearningWebServiceOutputColumnResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeOptionalObjectInput(
        map['inputs'],
        AzureMachineLearningWebServiceInputsResponse.fromMap,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureMachineLearningWebServiceOutputColumnResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
