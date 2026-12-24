// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferencesSort({
  /// The sort direction. This may be either `asc` or `desc`.
  final pulumi.Input<String?>? direction,

  /// Sort the dedicated inference endpoints by this key. This may be one of the keys listed in `filter`.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
