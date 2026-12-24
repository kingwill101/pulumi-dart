// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceSettingsMetadata({
  /// A metadata key/value items map. The total size of all keys and values must be less than 512KB
  final pulumi.Input<Map<String, String>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'items': ?items};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
