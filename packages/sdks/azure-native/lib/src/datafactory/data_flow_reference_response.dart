// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data flow reference type.
class const DataFlowReferenceResponse({
  /// Reference data flow parameters from dataset.
  final pulumi.Input<dynamic>? datasetParameters,

  /// Data flow parameters
  final pulumi.Input<dynamic>? parameters,

  /// Reference data flow name.
  required final pulumi.Input<String> referenceName,

  /// Data flow reference type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetParameters': ?datasetParameters,
      'parameters': ?parameters,
      'referenceName': referenceName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetParameters: pulumi.decodeOptionalInput(
        map['datasetParameters'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      referenceName: pulumi.decodeInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
