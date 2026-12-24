// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_dns_config.dart';
import 'service_health_check_config.dart';
import 'service_health_check_custom_config.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// The ARN of the service.
  final pulumi.Input<String?>? arn,

  /// The description of the service.
  final pulumi.Input<String?>? description,

  /// A complex type that contains information about the resource record sets that you want Amazon Route 53 to create when you register an instance. See `dnsConfig` Block for details.
  final pulumi.Input<ServiceDnsConfig?>? dnsConfig,

  /// A boolean that indicates all instances should be deleted from the service so that the service can be destroyed without error. These instances are not recoverable. Defaults to `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// A complex type that contains settings for an optional health check. Only for Public DNS namespaces. See `healthCheckConfig` Block for details.
  final pulumi.Input<ServiceHealthCheckConfig?>? healthCheckConfig,

  /// Please use `healthCheckConfig` instead. See `healthCheckCustomConfig` Block for details.
  final pulumi.Input<ServiceHealthCheckCustomConfig?>? healthCheckCustomConfig,

  /// The name of the service.
  final pulumi.Input<String?>? name,

  /// The ID of the namespace that you want to use to create the service.
  final pulumi.Input<String?>? namespaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the service. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// If present, specifies that the service instances are only discoverable using the `DiscoverInstances` API operation. No DNS records is registered for the service instances. The only valid value is `HTTP`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceDnsConfig,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'forceDestroy': ?forceDestroy,
      'healthCheckConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceHealthCheckConfig,
            Map<String, dynamic>
          >(healthCheckConfig, (value) => value.toMap()),
      'healthCheckCustomConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceHealthCheckCustomConfig,
            Map<String, dynamic>
          >(healthCheckCustomConfig, (value) => value.toMap()),
      'name': ?name,
      'namespaceId': ?namespaceId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        ServiceDnsConfig.fromMap,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      healthCheckConfig: pulumi.decodeOptionalObjectInput(
        map['healthCheckConfig'],
        ServiceHealthCheckConfig.fromMap,
      ),
      healthCheckCustomConfig: pulumi.decodeOptionalObjectInput(
        map['healthCheckCustomConfig'],
        ServiceHealthCheckCustomConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
