// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamWarmThroughput({
  /// Current warm throughput value on the stream.
  required final pulumi.Input<int> currentMibPs,

  /// Target warm throughput value on the stream.
  required final pulumi.Input<int> targetMibPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentMibPs': currentMibPs,
      'targetMibPs': targetMibPs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentMibPs: pulumi.decodeInput(map['currentMibPs'], pulumi.decodeInt),
      targetMibPs: pulumi.decodeInput(map['targetMibPs'], pulumi.decodeInt),
    );
  }
}
