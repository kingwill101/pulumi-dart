// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_msk_configuration_configuration_args_doc}
/// The set of arguments for Configuration.
/// {@endtemplate}
/// {@macro pulumi_msk_configuration_configuration_args_doc}
class const ConfigurationArgs({
  /// Description of the configuration.
  final pulumi.Input<String?>? description,

  /// List of Apache Kafka versions which can use this configuration.
  final pulumi.Input<List<String>?>? kafkaVersions,

  /// Name of the configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Contents of the server.properties file. Supported properties are documented in the [MSK Developer Guide](https://docs.aws.amazon.com/msk/latest/developerguide/msk-configuration-properties.html).
  required final pulumi.Input<String> serverProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'kafkaVersions': ?kafkaVersions,
      'name': ?name,
      'region': ?region,
      'serverProperties': serverProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaVersions: pulumi.decodeOptionalInput(
        map['kafkaVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverProperties: pulumi.decodeInput(
        map['serverProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
