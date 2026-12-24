// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This message only contains a field of double number array.
class const GoogleCloudIntegrationsV1alphaDoubleParameterArrayResponse({
  /// Double number array.
  required final pulumi.Input<List<double>> doubleValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'doubleValues': doubleValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleValues: pulumi.decodeInput(
        map['doubleValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
