// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlavorDataResponse({
  /// Model flavor-specific data.
  final pulumi.Input<Map<String, String>?>? data,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': ?data};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(
        map['data'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
