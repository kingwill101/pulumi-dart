// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_provider_configuration_github_authorization.dart';

class const IntegrationProviderConfigurationGithub({
  /// OAuth authorization used to create the integration. See `authorization` below.
  required final pulumi.Input<
    IntegrationProviderConfigurationGithubAuthorization
  >
  authorization,

  /// GitHub organization to install into. Omit for a personal account.
  final pulumi.Input<String?>? organizationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          pulumi.Input.mapInputValue<
            IntegrationProviderConfigurationGithubAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'organizationName': ?organizationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeObjectInput(
        map['authorization'],
        IntegrationProviderConfigurationGithubAuthorization.fromMap,
      ),
      organizationName: pulumi.decodeOptionalInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
    );
  }
}
