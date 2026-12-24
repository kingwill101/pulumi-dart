// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container config map.
class const ConfigMapResponse({
  /// The key value pairs dictionary in the config map.
  final pulumi.Input<Map<String, String>?>? keyValuePairs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyValuePairs': ?keyValuePairs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyValuePairs: pulumi.decodeOptionalInput(
        map['keyValuePairs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
