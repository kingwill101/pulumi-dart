// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInferenceProfilesInferenceProfileSummaryModel({
  /// ARN of the model.
  required final pulumi.Input<String> modelArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modelArn': modelArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
    );
  }
}
