// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineInputDataConfigBigqueryDestination({
  /// The BigQuery table to which the output is to be written.
  required final pulumi.Input<String> outputUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'outputUri': outputUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputUri: pulumi.decodeInput(map['outputUri'], pulumi.decodeString),
    );
  }
}
