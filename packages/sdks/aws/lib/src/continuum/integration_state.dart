// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'integration_provider_configuration.dart';

/// Input properties used for looking up and filtering Integration resources.
class IntegrationState {
  /// ARN of the integration.
  final pulumi.Input<String?>? arn;
  /// Time the integration was created.
  final pulumi.Input<String?>? createdAt;
  /// Type of the integration: `GITHUB`, `GITLAB` or `S3`.
  final pulumi.Input<String?>? integrationType;
  /// Name of the integration. Must be between 1 and 255 characters.
  final pulumi.Input<String?>? name;
  /// Code source configuration. See `providerConfiguration` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<IntegrationProviderConfiguration?>? providerConfiguration;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Time the integration was last updated.
  final pulumi.Input<String?>? updatedAt;

  /// Creates a new [IntegrationState].
  /// [arn] ARN of the integration.
  /// [createdAt] Time the integration was created.
  /// [integrationType] Type of the integration: `GITHUB`, `GITLAB` or `S3`.
  /// [name] Name of the integration. Must be between 1 and 255 characters.
  /// [providerConfiguration] Code source configuration. See `providerConfiguration` below.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [updatedAt] Time the integration was last updated.
  const IntegrationState({
    this.arn,
    this.createdAt,
    this.integrationType,
    this.name,
    this.providerConfiguration,
    this.region,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'integrationType': ?integrationType,
      'name': ?name,
      'providerConfiguration': ?pulumi.Input.mapOptionalInputValue<IntegrationProviderConfiguration, Map<String, dynamic>>(providerConfiguration, (value) => value.toMap()),
      'region': ?region,
      'updatedAt': ?updatedAt,
    };
  }

  factory IntegrationState.fromMap(Map<String, dynamic> map) {
    return IntegrationState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      integrationType: (() { final guardedValue = map['integrationType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      providerConfiguration: (() { final guardedValue = map['providerConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(IntegrationProviderConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      updatedAt: (() { final guardedValue = map['updatedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
