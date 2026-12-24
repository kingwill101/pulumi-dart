// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_provider_configuration.dart';

/// {@template pulumi_continuum_integration_integration_args_doc}
/// The set of arguments for Integration.
/// {@endtemplate}
/// {@macro pulumi_continuum_integration_integration_args_doc}
class const IntegrationArgs({
  /// Name of the integration. Must be between 1 and 255 characters.
  final pulumi.Input<String?>? name,

  /// Code source configuration. See `providerConfiguration` below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<IntegrationProviderConfiguration>
  providerConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'providerConfiguration':
          pulumi.Input.mapInputValue<
            IntegrationProviderConfiguration,
            Map<String, dynamic>
          >(providerConfiguration, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerConfiguration: pulumi.decodeObjectInput(
        map['providerConfiguration'],
        IntegrationProviderConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
