// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_type_schema_response.dart';

/// Kubernetes properties
class KubernetesPropertiesResponse {
  /// Default instance type
  final pulumi.Input<String?>? defaultInstanceType;

  /// Extension instance release train.
  final pulumi.Input<String?>? extensionInstanceReleaseTrain;

  /// Extension principal-id.
  final pulumi.Input<String?>? extensionPrincipalId;

  /// Instance Type Schema
  final pulumi.Input<Map<String, InstanceTypeSchemaResponse>?>? instanceTypes;

  /// Compute namespace
  final pulumi.Input<String?>? namespace;

  /// Relay connection string.
  final pulumi.Input<String?>? relayConnectionString;

  /// ServiceBus connection string.
  final pulumi.Input<String?>? serviceBusConnectionString;

  /// VC name.
  final pulumi.Input<String?>? vcName;

  /// Creates a new [KubernetesPropertiesResponse].
  /// [defaultInstanceType] Default instance type
  /// [extensionInstanceReleaseTrain] Extension instance release train.
  /// [extensionPrincipalId] Extension principal-id.
  /// [instanceTypes] Instance Type Schema
  /// [namespace] Compute namespace
  /// [relayConnectionString] Relay connection string.
  /// [serviceBusConnectionString] ServiceBus connection string.
  /// [vcName] VC name.
  new({
    this.defaultInstanceType,
    this.extensionInstanceReleaseTrain,
    this.extensionPrincipalId,
    this.instanceTypes,
    pulumi.Input<String?>? namespace,
    this.relayConnectionString,
    this.serviceBusConnectionString,
    this.vcName,
  }) : namespace = namespace ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultInstanceType': ?defaultInstanceType,
      'extensionInstanceReleaseTrain': ?extensionInstanceReleaseTrain,
      'extensionPrincipalId': ?extensionPrincipalId,
      'instanceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, InstanceTypeSchemaResponse>,
            Map<String, Map<String, dynamic>>
          >(
            instanceTypes,
            (value) =>
                pulumi.Input.encodeMapValues<
                  InstanceTypeSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namespace': ?namespace,
      'relayConnectionString': ?relayConnectionString,
      'serviceBusConnectionString': ?serviceBusConnectionString,
      'vcName': ?vcName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultInstanceType: pulumi.decodeOptionalInput(
        map['defaultInstanceType'],
        pulumi.decodeString,
      ),
      extensionInstanceReleaseTrain: pulumi.decodeOptionalInput(
        map['extensionInstanceReleaseTrain'],
        pulumi.decodeString,
      ),
      extensionPrincipalId: pulumi.decodeOptionalInput(
        map['extensionPrincipalId'],
        pulumi.decodeString,
      ),
      instanceTypes: pulumi.decodeOptionalInput(
        map['instanceTypes'],
        (value) =>
            pulumi.decodeObjectMap(value, InstanceTypeSchemaResponse.fromMap),
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      relayConnectionString: pulumi.decodeOptionalInput(
        map['relayConnectionString'],
        pulumi.decodeString,
      ),
      serviceBusConnectionString: pulumi.decodeOptionalInput(
        map['serviceBusConnectionString'],
        pulumi.decodeString,
      ),
      vcName: pulumi.decodeOptionalInput(map['vcName'], pulumi.decodeString),
    );
  }
}
