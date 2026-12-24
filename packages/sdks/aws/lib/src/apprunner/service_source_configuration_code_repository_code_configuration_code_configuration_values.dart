// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSourceConfigurationCodeRepositoryCodeConfigurationCodeConfigurationValues({
  /// Command App Runner runs to build your application.
  final pulumi.Input<String?>? buildCommand,

  /// Port that your application listens to in the container. Defaults to `"8080"`.
  final pulumi.Input<String?>? port,

  /// Runtime environment type for building and running an App Runner service. Represents a programming language runtime. Valid values: `PYTHON_3`, `PYTHON_311`, `NODEJS_12`, `NODEJS_14`, `NODEJS_16`, `NODEJS_18`, `NODEJS_22`, `CORRETTO_8`, `CORRETTO_11`, `GO_1`, `DOTNET_6`, `PHP_81`, `RUBY_31`. See [App Runner managed platforms](https://docs.aws.amazon.com/apprunner/latest/dg/service-source-code.html#service-source-code.managed-platforms) for runtime support and availability.
  required final pulumi.Input<String> runtime,

  /// Secrets and parameters available to your service as environment variables. A map of key/value pairs, where the key is the desired name of the Secret in the environment (i.e. it does not have to match the name of the secret in Secrets Manager or SSM Parameter Store), and the value is the ARN of the secret from AWS Secrets Manager or the ARN of the parameter in AWS SSM Parameter Store.
  final pulumi.Input<Map<String, String>?>? runtimeEnvironmentSecrets,

  /// Environment variables available to your running App Runner service. A map of key/value pairs. Keys with a prefix of `AWSAPPRUNNER` are reserved for system use and aren't valid.
  final pulumi.Input<Map<String, String>?>? runtimeEnvironmentVariables,

  /// Command App Runner runs to start your application.
  final pulumi.Input<String?>? startCommand,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildCommand': ?buildCommand,
      'port': ?port,
      'runtime': runtime,
      'runtimeEnvironmentSecrets': ?runtimeEnvironmentSecrets,
      'runtimeEnvironmentVariables': ?runtimeEnvironmentVariables,
      'startCommand': ?startCommand,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
      runtimeEnvironmentSecrets: pulumi.decodeOptionalInput(
        map['runtimeEnvironmentSecrets'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runtimeEnvironmentVariables: pulumi.decodeOptionalInput(
        map['runtimeEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startCommand: pulumi.decodeOptionalInput(
        map['startCommand'],
        pulumi.decodeString,
      ),
    );
  }
}
