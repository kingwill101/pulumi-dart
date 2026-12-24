// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_uptime_check_ips_uptime_check_ip.dart';

/// Result data returned by getUptimeCheckIPs.
class const GetUptimeCheckIPsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of uptime check IPs used by Stackdriver Monitoring. Each `uptimeCheckIp` contains:
  final List<GetUptimeCheckIPsUptimeCheckIp>? uptimeCheckIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'uptimeCheckIps': ?switch (uptimeCheckIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUptimeCheckIPsUptimeCheckIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      uptimeCheckIps: pulumi.decodeOptional(
        map['uptimeCheckIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUptimeCheckIPsUptimeCheckIp.fromMap,
        ),
      ),
    );
  }
}
