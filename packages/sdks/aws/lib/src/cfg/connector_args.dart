// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_connector_configuration.dart';

/// {@template pulumi_cfg_connector_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_cfg_connector_connector_args_doc}
class const ConnectorArgs({
  /// Provider-specific configuration for connecting to the third-party cloud service provider. See `connectorConfiguration` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<ConnectorConnectorConfiguration>
  connectorConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorConfiguration':
          pulumi.Input.mapInputValue<
            ConnectorConnectorConfiguration,
            Map<String, dynamic>
          >(connectorConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorConfiguration: pulumi.decodeObjectInput(
        map['connectorConfiguration'],
        ConnectorConnectorConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
