// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'integration_provider_configuration.dart';

/// {@template pulumi_continuum_integration_integration_args_doc}
/// The set of arguments for Integration.
/// {@endtemplate}
/// {@macro pulumi_continuum_integration_integration_args_doc}
class IntegrationArgs {
  /// Name of the integration. Must be between 1 and 255 characters.
  final pulumi.Input<String?>? name;
  /// Code source configuration. See `providerConfiguration` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<IntegrationProviderConfiguration> providerConfiguration;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// Creates a new [IntegrationArgs].
  /// [name] Name of the integration. Must be between 1 and 255 characters.
  /// [providerConfiguration] Code source configuration. See `providerConfiguration` below.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  const IntegrationArgs({
    this.name,
    required this.providerConfiguration,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'providerConfiguration': pulumi.Input.mapInputValue<IntegrationProviderConfiguration, Map<String, dynamic>>(providerConfiguration, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory IntegrationArgs.fromMap(Map<String, dynamic> map) {
    return IntegrationArgs(
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      providerConfiguration: pulumi.Input.fromValue(IntegrationProviderConfiguration.fromMap((map['providerConfiguration']! as Map).cast<String, dynamic>())),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
