// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountBlobPropertiesDeleteRetentionPolicy({
  /// Specifies the number of days that the blob should be retained, between `1` and `365` days. Defaults to `7`.
  final pulumi.Input<int?>? days,

  /// Indicates whether permanent deletion of the soft deleted blob versions and snapshots is allowed. Defaults to `false`.
  ///
  /// &gt; **Note:** `permanentDeleteEnabled` cannot be set to true if a `restorePolicy` block is defined.
  final pulumi.Input<bool?>? permanentDeleteEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'permanentDeleteEnabled': ?permanentDeleteEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      permanentDeleteEnabled: pulumi.decodeOptionalInput(
        map['permanentDeleteEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
