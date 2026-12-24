// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseAclConfiguration({
  /// Amazon S3 canned ACL that Athena should specify when storing query results. Valid value is `BUCKET_OWNER_FULL_CONTROL`.
  ///
  /// &gt; **NOTE:** When Athena queries are executed, result files may be created in the specified bucket. Consider using `forceDestroy` on the bucket too in order to avoid any problems when destroying the bucket.
  required final pulumi.Input<String> s3AclOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3AclOption': s3AclOption};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3AclOption: pulumi.decodeInput(map['s3AclOption'], pulumi.decodeString),
    );
  }
}
