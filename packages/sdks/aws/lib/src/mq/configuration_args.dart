// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mq_configuration_configuration_args_doc}
/// The set of arguments for Configuration.
/// {@endtemplate}
/// {@macro pulumi_mq_configuration_configuration_args_doc}
class const ConfigurationArgs({
  /// Authentication strategy associated with the configuration. Valid values are `simple` and `ldap`. `ldap` is not supported for RabbitMQ engine type.
  final pulumi.Input<String?>? authenticationStrategy,

  /// Broker configuration in XML format for ActiveMQ or Cuttlefish format for RabbitMQ. See [AWS documentation](https://docs.aws.amazon.com/amazon-mq/latest/developer-guide/amazon-mq-broker-configuration-parameters.html) for supported parameters and format of the XML.
  required final pulumi.Input<String> data,

  /// Description of the configuration.
  final pulumi.Input<String?>? description,

  /// Type of broker engine. Valid values are `ActiveMQ` and `RabbitMQ`.
  required final pulumi.Input<String> engineType,

  /// Version of the broker engine.
  required final pulumi.Input<String> engineVersion,

  /// Name of the configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set to `true` if you do not wish the configuration to be deleted at destroy time, and instead just remove the configuration from the Terraform state. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Key-value map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationStrategy': ?authenticationStrategy,
      'data': data,
      'description': ?description,
      'engineType': engineType,
      'engineVersion': engineVersion,
      'name': ?name,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationStrategy: pulumi.decodeOptionalInput(
        map['authenticationStrategy'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
