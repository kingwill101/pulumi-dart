// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketAbacAbacStatus({
  /// ABAC status of the general purpose bucket. Valid values are `Enabled` and `Disabled`. By default, ABAC is disabled for all Amazon S3 general purpose buckets.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(status: pulumi.decodeInput(map['status'], pulumi.decodeString));
  }
}
