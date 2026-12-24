// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpacesKeyGrant({
  /// Name of the bucket associated with this grant. In case of a `fullaccess` permission, this value should be an empty string.
  required final pulumi.Input<String> bucket,

  /// Permission associated with this grant. Values can be `read`, `readwrite`, `fullaccess`.
  required final pulumi.Input<String> permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'permission': permission};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
    );
  }
}
