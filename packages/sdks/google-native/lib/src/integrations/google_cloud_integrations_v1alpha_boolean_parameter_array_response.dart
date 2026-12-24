// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This message only contains a field of boolean array.
class const GoogleCloudIntegrationsV1alphaBooleanParameterArrayResponse({
  /// Boolean array.
  required final pulumi.Input<List<bool>> booleanValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'booleanValues': booleanValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValues: pulumi.decodeInput(
        map['booleanValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
    );
  }
}
