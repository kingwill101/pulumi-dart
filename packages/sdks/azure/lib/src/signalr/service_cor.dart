// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceCor({
  /// A list of origins which should be able to make cross-origin calls. `*` can be used to allow all calls.
  required final pulumi.Input<List<String>> allowedOrigins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedOrigins': allowedOrigins};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
