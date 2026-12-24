// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for tuning the Kubernetes client used by a Provider.
class const KubeClientSettings({
  /// Maximum burst for throttle. Default value is 120.
  final pulumi.Input<int?>? burst,

  /// Maximum queries per second (QPS) to the API server from this client. Default value is 50.
  final pulumi.Input<double?>? qps,

  /// Maximum time in seconds to wait before cancelling a HTTP request to the Kubernetes server. Default value is 32.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'burst': ?burst, 'qps': ?qps, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burst: pulumi.decodeOptionalInput(map['burst'], pulumi.decodeInt),
      qps: pulumi.decodeOptionalInput(map['qps'], pulumi.decodeNumber),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
