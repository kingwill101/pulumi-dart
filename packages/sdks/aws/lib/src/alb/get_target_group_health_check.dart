// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTargetGroupHealthCheck({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<int> healthyThreshold,
  required final pulumi.Input<int> interval,
  required final pulumi.Input<String> matcher,
  required final pulumi.Input<String> path,
  required final pulumi.Input<String> port,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<int> timeout,
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'healthyThreshold': healthyThreshold,
      'interval': interval,
      'matcher': matcher,
      'path': path,
      'port': port,
      'protocol': protocol,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      matcher: pulumi.decodeInput(map['matcher'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
