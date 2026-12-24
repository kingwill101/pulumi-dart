// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1StudyConfigParameterSpecCategoricalValueSpecResponse({
  /// Must be specified if type is `CATEGORICAL`. The list of possible categories.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
