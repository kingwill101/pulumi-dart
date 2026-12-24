// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_source_configuration_cognito_user_pool_configuration.dart';
import 'identity_source_configuration_open_id_connect_configuration.dart';

class const IdentitySourceConfiguration({
  /// Configuration details of an Amazon Cognito user pool that Verified Permissions can use as a source of authenticated identities as entities. See Cognito User Pool Configuration below.
  final pulumi.Input<IdentitySourceConfigurationCognitoUserPoolConfiguration?>?
  cognitoUserPoolConfiguration,

  /// Configuration details of an OpenID Connect (OIDC) identity provider, or identity source, that Verified Permissions can use to generate entities from authenticated identities. See Open ID Connect Configuration below.
  final pulumi.Input<IdentitySourceConfigurationOpenIdConnectConfiguration?>?
  openIdConnectConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitoUserPoolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfigurationCognitoUserPoolConfiguration,
            Map<String, dynamic>
          >(cognitoUserPoolConfiguration, (value) => value.toMap()),
      'openIdConnectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfigurationOpenIdConnectConfiguration,
            Map<String, dynamic>
          >(openIdConnectConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitoUserPoolConfiguration: pulumi.decodeOptionalObjectInput(
        map['cognitoUserPoolConfiguration'],
        IdentitySourceConfigurationCognitoUserPoolConfiguration.fromMap,
      ),
      openIdConnectConfiguration: pulumi.decodeOptionalObjectInput(
        map['openIdConnectConfiguration'],
        IdentitySourceConfigurationOpenIdConnectConfiguration.fromMap,
      ),
    );
  }
}
