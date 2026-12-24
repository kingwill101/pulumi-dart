// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_dns_config.dart';
import 'get_service_health_check_config.dart';
import 'get_service_health_check_custom_config.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// ARN of the service.
  final String? arn,

  /// Description of the service.
  final String? description,

  /// Complex type that contains information about the resource record sets that you want Amazon Route 53 to create when you register an instance. See `dnsConfig` Block for details.
  final List<GetServiceDnsConfig>? dnsConfigs,

  /// Complex type that contains settings for an optional health check. Only for Public DNS namespaces. See `healthCheckConfig` Block for details.
  final List<GetServiceHealthCheckConfig>? healthCheckConfigs,

  /// A complex type that contains settings for ECS managed health checks. See `healthCheckCustomConfig` Block for details.
  final List<GetServiceHealthCheckCustomConfig>? healthCheckCustomConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// ID of the namespace to use for DNS configuration.
  final String? namespaceId,
  final String? region,

  /// Map of tags to assign to the service. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'dnsConfigs': ?switch (dnsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceDnsConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'healthCheckConfigs': ?switch (healthCheckConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceHealthCheckConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthCheckCustomConfigs': ?switch (healthCheckCustomConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceHealthCheckCustomConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsConfigs: pulumi.decodeOptional(
        map['dnsConfigs'],
        (value) => pulumi.decodeObjectList(value, GetServiceDnsConfig.fromMap),
      ),
      healthCheckConfigs: pulumi.decodeOptional(
        map['healthCheckConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceHealthCheckConfig.fromMap),
      ),
      healthCheckCustomConfigs: pulumi.decodeOptional(
        map['healthCheckCustomConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHealthCheckCustomConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
