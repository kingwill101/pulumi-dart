// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_v2_connector_provider.dart';
import 'connector_v2_health.dart';

/// Input properties used for looking up and filtering ConnectorV2 resources.
class const ConnectorV2State({
  /// ARN of the connector.
  final pulumi.Input<String?>? arn,

  /// ID of the connector.
  final pulumi.Input<String?>? connectorId,

  /// Third-party provider details. See `connectorProvider` below.
  final pulumi.Input<ConnectorV2ConnectorProvider?>? connectorProvider,

  /// A description of the connector.
  final pulumi.Input<String?>? description,

  /// Current health status. See `health` below.
  final pulumi.Input<List<ConnectorV2Health>?>? healths,

  /// ARN of KMS key for connector encryption.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The name of the connector.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectorId': ?connectorId,
      'connectorProvider':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorV2ConnectorProvider,
            Map<String, dynamic>
          >(connectorProvider, (value) => value.toMap()),
      'description': ?description,
      'healths':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectorV2Health>,
            List<Map<String, dynamic>>
          >(
            healths,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorV2Health,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectorId: pulumi.decodeOptionalInput(
        map['connectorId'],
        pulumi.decodeString,
      ),
      connectorProvider: pulumi.decodeOptionalObjectInput(
        map['connectorProvider'],
        ConnectorV2ConnectorProvider.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      healths: pulumi.decodeOptionalInput(
        map['healths'],
        (value) => pulumi.decodeObjectList(value, ConnectorV2Health.fromMap),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
