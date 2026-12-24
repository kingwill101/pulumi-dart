// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route53_health_checks_health_check.dart';

/// Result data returned by getRoute53HealthChecks.
class const GetRoute53HealthChecksResult({
  /// List of Route53 health checks associated with the plan. Each health check contains:
  final List<GetRoute53HealthChecksHealthCheck>? healthChecks,
  final String? planArn,

  /// Region for the health check.
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthChecks': ?switch (healthChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoute53HealthChecksHealthCheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'planArn': ?planArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthChecks: pulumi.decodeOptional(
        map['healthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoute53HealthChecksHealthCheck.fromMap,
        ),
      ),
      planArn: pulumi.decodeOptional(map['planArn'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
