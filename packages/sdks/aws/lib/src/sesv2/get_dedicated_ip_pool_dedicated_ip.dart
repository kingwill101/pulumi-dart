// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedIpPoolDedicatedIp({
  /// IPv4 address.
  required final pulumi.Input<String> ip,

  /// How complete the dedicated IP warm-up process is. When this value equals `1`, the address has completed the warm-up process and is ready for use.
  required final pulumi.Input<int> warmupPercentage,

  /// Warm-up status of a dedicated IP address. Valid values: `IN_PROGRESS`, `DONE`.
  required final pulumi.Input<String> warmupStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ip,
      'warmupPercentage': warmupPercentage,
      'warmupStatus': warmupStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      warmupPercentage: pulumi.decodeInput(
        map['warmupPercentage'],
        pulumi.decodeInt,
      ),
      warmupStatus: pulumi.decodeInput(
        map['warmupStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
