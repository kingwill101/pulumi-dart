// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_provider_oauth2_settings.dart';

/// {@template pulumi_apimanagement_authorization_provider_args_doc}
/// The set of arguments for AuthorizationProvider.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_authorization_provider_args_doc}
class const AuthorizationProviderArgs({
  /// Identifier of the authorization provider.
  final pulumi.Input<String?>? authorizationProviderId,

  /// Authorization Provider name. Must be 1 to 300 characters long.
  final pulumi.Input<String?>? displayName,

  /// Identity provider name. Must be 1 to 300 characters long.
  final pulumi.Input<String?>? identityProvider,

  /// OAuth2 settings
  final pulumi.Input<AuthorizationProviderOAuth2Settings?>? oauth2,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationProviderId': ?authorizationProviderId,
      'displayName': ?displayName,
      'identityProvider': ?identityProvider,
      'oauth2':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationProviderOAuth2Settings,
            Map<String, dynamic>
          >(oauth2, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationProviderId: pulumi.decodeOptionalInput(
        map['authorizationProviderId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identityProvider: pulumi.decodeOptionalInput(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      oauth2: pulumi.decodeOptionalObjectInput(
        map['oauth2'],
        AuthorizationProviderOAuth2Settings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
