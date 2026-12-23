// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'integration_provider_configuration_github_authorization.dart';

class IntegrationProviderConfigurationGithub {
  /// OAuth authorization used to create the integration. See `authorization` below.
  final pulumi.Input<IntegrationProviderConfigurationGithubAuthorization> authorization;
  /// GitHub organization to install into. Omit for a personal account.
  final pulumi.Input<String?>? organizationName;

  /// Creates a new [IntegrationProviderConfigurationGithub].
  /// [authorization] OAuth authorization used to create the integration. See `authorization` below.
  /// [organizationName] GitHub organization to install into. Omit for a personal account.
  const IntegrationProviderConfigurationGithub({
    required this.authorization,
    this.organizationName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization': pulumi.Input.mapInputValue<IntegrationProviderConfigurationGithubAuthorization, Map<String, dynamic>>(authorization, (value) => value.toMap()),
      'organizationName': ?organizationName,
    };
  }

  factory IntegrationProviderConfigurationGithub.fromMap(Map<String, dynamic> map) {
    return IntegrationProviderConfigurationGithub(
      authorization: pulumi.Input.fromValue(IntegrationProviderConfigurationGithubAuthorization.fromMap((map['authorization']! as Map).cast<String, dynamic>())),
      organizationName: (() { final guardedValue = map['organizationName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
