// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'integration_provider_configuration_github.dart';
import 'integration_provider_configuration_gitlab.dart';
import 'integration_provider_configuration_s3.dart';

class IntegrationProviderConfiguration {
  /// GitHub configuration. See `github` below.
  final pulumi.Input<IntegrationProviderConfigurationGithub?>? github;
  /// GitLab configuration. See `gitlab` below.
  final pulumi.Input<IntegrationProviderConfigurationGitlab?>? gitlab;
  /// Amazon S3 configuration. See `s3` below.
  final pulumi.Input<IntegrationProviderConfigurationS3?>? s3;

  /// Creates a new [IntegrationProviderConfiguration].
  /// [github] GitHub configuration. See `github` below.
  /// [gitlab] GitLab configuration. See `gitlab` below.
  /// [s3] Amazon S3 configuration. See `s3` below.
  const IntegrationProviderConfiguration({
    this.github,
    this.gitlab,
    this.s3,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'github': ?pulumi.Input.mapOptionalInputValue<IntegrationProviderConfigurationGithub, Map<String, dynamic>>(github, (value) => value.toMap()),
      'gitlab': ?pulumi.Input.mapOptionalInputValue<IntegrationProviderConfigurationGitlab, Map<String, dynamic>>(gitlab, (value) => value.toMap()),
      's3': ?pulumi.Input.mapOptionalInputValue<IntegrationProviderConfigurationS3, Map<String, dynamic>>(s3, (value) => value.toMap()),
    };
  }

  factory IntegrationProviderConfiguration.fromMap(Map<String, dynamic> map) {
    return IntegrationProviderConfiguration(
      github: (() { final guardedValue = map['github']; if (guardedValue == null) return null; return pulumi.Input.fromValue(IntegrationProviderConfigurationGithub.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      gitlab: (() { final guardedValue = map['gitlab']; if (guardedValue == null) return null; return pulumi.Input.fromValue(IntegrationProviderConfigurationGitlab.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      s3: (() { final guardedValue = map['s3']; if (guardedValue == null) return null; return pulumi.Input.fromValue(IntegrationProviderConfigurationS3.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
