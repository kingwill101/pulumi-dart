// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerHealthCheck({
  /// The number of checks before the instance is declared healthy.
  required final pulumi.Input<int> healthyThreshold,

  /// The interval between checks.
  required final pulumi.Input<int> interval,

  /// The target of the check. Valid pattern is "${PROTOCOL}:${PORT}${PATH}", where PROTOCOL
  /// values are:
  /// * `HTTP`, `HTTPS` - PORT and PATH are required
  /// * `TCP`, `SSL` - PORT is required, PATH is not supported
  required final pulumi.Input<String> target,

  /// The length of time before the check times out.
  ///
  /// &gt; **Note:** If the ARN of the `sslCertificateId` references a certificate signed by an ECDSA key, ELB only supports the P256 and P384 curves. Using a certificate signed by a different curve could produce `ERR_SSL_VERSION_OR_CIPHER_MISMATCH` in your browser.
  required final pulumi.Input<int> timeout,

  /// The number of checks before the instance is declared unhealthy.
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthyThreshold': healthyThreshold,
      'interval': interval,
      'target': target,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
