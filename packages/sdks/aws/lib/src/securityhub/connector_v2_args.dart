// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_v2_connector_provider.dart';

/// {@template pulumi_securityhub_connector_v2_connector_v2_args_doc}
/// The set of arguments for ConnectorV2.
/// {@endtemplate}
/// {@macro pulumi_securityhub_connector_v2_connector_v2_args_doc}
class const ConnectorV2Args({
  /// Third-party provider details. See `connectorProvider` below.
  required final pulumi.Input<ConnectorV2ConnectorProvider> connectorProvider,

  /// A description of the connector.
  final pulumi.Input<String?>? description,

  /// ARN of KMS key for connector encryption.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The name of the connector.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorProvider':
          pulumi.Input.mapInputValue<
            ConnectorV2ConnectorProvider,
            Map<String, dynamic>
          >(connectorProvider, (value) => value.toMap()),
      'description': ?description,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorProvider: pulumi.decodeObjectInput(
        map['connectorProvider'],
        ConnectorV2ConnectorProvider.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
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
    );
  }
}
