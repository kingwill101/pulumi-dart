// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the spec to match discrete values from parent parameter.
class const GoogleCloudMlV1StudyConfigParameterSpecMatchingParentDiscreteValueSpecResponse({
  /// Matches values of the parent parameter with type 'DISCRETE'. All values must exist in `discrete_value_spec` of parent parameter.
  required final pulumi.Input<List<double>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
