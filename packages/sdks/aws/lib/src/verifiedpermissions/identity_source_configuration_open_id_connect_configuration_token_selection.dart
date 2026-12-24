// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_source_configuration_open_id_connect_configuration_token_selection_access_token_only.dart';
import 'identity_source_configuration_open_id_connect_configuration_token_selection_identity_token_only.dart';

class const IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelection({
  /// OIDC configuration for processing access tokens. See Access Token Only below.
  final pulumi.Input<
    IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionAccessTokenOnly?
  >?
  accessTokenOnly,

  /// OIDC configuration for processing identity (ID) tokens. See Identity Token Only below.
  final pulumi.Input<
    IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionIdentityTokenOnly?
  >?
  identityTokenOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenOnly':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionAccessTokenOnly,
            Map<String, dynamic>
          >(accessTokenOnly, (value) => value.toMap()),
      'identityTokenOnly':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionIdentityTokenOnly,
            Map<String, dynamic>
          >(identityTokenOnly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenOnly: pulumi.decodeOptionalObjectInput(
        map['accessTokenOnly'],
        IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionAccessTokenOnly
            .fromMap,
      ),
      identityTokenOnly: pulumi.decodeOptionalObjectInput(
        map['identityTokenOnly'],
        IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionIdentityTokenOnly
            .fromMap,
      ),
    );
  }
}
