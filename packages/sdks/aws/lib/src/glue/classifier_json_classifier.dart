// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassifierJsonClassifier({
  /// `JsonPath` string defining the JSON data for the classifier to classify. AWS Glue supports a subset of `JsonPath`, as described in [Writing JsonPath Custom Classifiers](https://docs.aws.amazon.com/glue/latest/dg/custom-classifier.html#custom-classifier-json).
  required final pulumi.Input<String> jsonPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonPath': jsonPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonPath: pulumi.decodeInput(map['jsonPath'], pulumi.decodeString),
    );
  }
}
