// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerAccessLogs({
  required final pulumi.Input<String> bucket,
  required final pulumi.Input<String> bucketPrefix,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<int> interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketPrefix': bucketPrefix,
      'enabled': enabled,
      'interval': interval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
    );
  }
}
