// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_provider_configuration_github.dart';
import 'integration_provider_configuration_gitlab.dart';
import 'integration_provider_configuration_s3.dart';

class const IntegrationProviderConfiguration({
  /// GitHub configuration. See `github` below.
  final pulumi.Input<IntegrationProviderConfigurationGithub?>? github,

  /// GitLab configuration. See `gitlab` below.
  final pulumi.Input<IntegrationProviderConfigurationGitlab?>? gitlab,

  /// Amazon S3 configuration. See `s3` below.
  final pulumi.Input<IntegrationProviderConfigurationS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationProviderConfigurationGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationProviderConfigurationGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationProviderConfigurationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        IntegrationProviderConfigurationGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        IntegrationProviderConfigurationGitlab.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        IntegrationProviderConfigurationS3.fromMap,
      ),
    );
  }
}
