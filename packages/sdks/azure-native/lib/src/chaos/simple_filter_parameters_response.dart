// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model that represents the Simple filter parameters.
class const SimpleFilterParametersResponse({
  /// List of Azure availability zones to filter targets by.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zones': ?zones};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
