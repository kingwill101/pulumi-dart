// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoute53HealthChecksHealthCheck({
  /// ID of the Route53 health check.
  required final pulumi.Input<String> healthCheckId,

  /// Hosted zone ID for the health check.
  required final pulumi.Input<String> hostedZoneId,

  /// Record name for the health check.
  required final pulumi.Input<String> recordName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// Status of the health check. Valid values: `healthy`, `unhealthy`, `unknown`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckId': healthCheckId,
      'hostedZoneId': hostedZoneId,
      'recordName': recordName,
      'region': region,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckId: pulumi.decodeInput(
        map['healthCheckId'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      recordName: pulumi.decodeInput(map['recordName'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
