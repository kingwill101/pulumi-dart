// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountBlobPropertiesContainerDeleteRetentionPolicy({
  /// Specifies the number of days that the container should be retained, between `1` and `365` days. Defaults to `7`.
  final pulumi.Input<int?>? days,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
    );
  }
}
