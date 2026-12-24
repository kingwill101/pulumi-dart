// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Configuration resources.
class const ConfigurationState({
  /// ARN of the configuration.
  final pulumi.Input<String?>? arn,

  /// Description of the configuration.
  final pulumi.Input<String?>? description,

  /// List of Apache Kafka versions which can use this configuration.
  final pulumi.Input<List<String>?>? kafkaVersions,

  /// Latest revision of the configuration.
  final pulumi.Input<int?>? latestRevision,

  /// Name of the configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Contents of the server.properties file. Supported properties are documented in the [MSK Developer Guide](https://docs.aws.amazon.com/msk/latest/developerguide/msk-configuration-properties.html).
  final pulumi.Input<String?>? serverProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'kafkaVersions': ?kafkaVersions,
      'latestRevision': ?latestRevision,
      'name': ?name,
      'region': ?region,
      'serverProperties': ?serverProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaVersions: pulumi.decodeOptionalInput(
        map['kafkaVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverProperties: pulumi.decodeOptionalInput(
        map['serverProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
