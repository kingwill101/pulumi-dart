// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubscriptionMessageTransformAiInferenceUnstructuredInference({
  /// A parameters object to be included in each inference request.
  /// The parameters object is combined with the data field of the Pub/Sub
  /// message to form the inference request.
  required final pulumi.Input<Map<String, String>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameters': parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
