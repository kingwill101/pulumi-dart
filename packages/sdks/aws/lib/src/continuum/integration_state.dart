// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_provider_configuration.dart';

/// Input properties used for looking up and filtering Integration resources.
class const IntegrationState({
  /// ARN of the integration.
  final pulumi.Input<String?>? arn,

  /// Time the integration was created.
  final pulumi.Input<String?>? createdAt,

  /// Type of the integration: `GITHUB`, `GITLAB` or `S3`.
  final pulumi.Input<String?>? integrationType,

  /// Name of the integration. Must be between 1 and 255 characters.
  final pulumi.Input<String?>? name,

  /// Code source configuration. See `providerConfiguration` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<IntegrationProviderConfiguration?>? providerConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Time the integration was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'integrationType': ?integrationType,
      'name': ?name,
      'providerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationProviderConfiguration,
            Map<String, dynamic>
          >(providerConfiguration, (value) => value.toMap()),
      'region': ?region,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      integrationType: pulumi.decodeOptionalInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerConfiguration: pulumi.decodeOptionalObjectInput(
        map['providerConfiguration'],
        IntegrationProviderConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
