// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountBlobPropertiesRestorePolicy({
  /// Specifies the number of days that the blob can be restored, between `1` and `365` days. This must be less than the `days` specified for `deleteRetentionPolicy`.
  required final pulumi.Input<int> days,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': days};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(days: pulumi.decodeInput(map['days'], pulumi.decodeInt));
  }
}
