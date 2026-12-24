// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowletDataFlowTransformationFlowlet({
  /// Specifies the reference data flow parameters from dataset.
  final pulumi.Input<String?>? datasetParameters,

  /// The name for the Data Factory Flowlet.
  required final pulumi.Input<String> name,

  /// A map of parameters to associate with the Data Factory Flowlet.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetParameters': ?datasetParameters,
      'name': name,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetParameters: pulumi.decodeOptionalInput(
        map['datasetParameters'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
