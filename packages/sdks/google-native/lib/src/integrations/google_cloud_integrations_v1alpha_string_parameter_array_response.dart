// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This message only contains a field of string array.
class const GoogleCloudIntegrationsV1alphaStringParameterArrayResponse({
  /// String array.
  required final pulumi.Input<List<String>> stringValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stringValues': stringValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringValues: pulumi.decodeInput(
        map['stringValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
