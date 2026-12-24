// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpacesKeyGrant({
  /// The name of the bucket to grant the key access to.
  required final pulumi.Input<String> bucket,

  /// The permission to grant the key. Valid values are `read`, `readwrite`, or `fullaccess`.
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
