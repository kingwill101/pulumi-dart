// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_id_connect_client_credential_v1.dart';
import 'open_id_connect_config.dart';

/// The configuration settings of the app registration for the custom Open ID Connect provider.
class const OpenIdConnectRegistrationV1({
  /// The authentication credentials of the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectClientCredentialV1?>? clientCredential,

  /// The client id of the custom Open ID Connect provider.
  final pulumi.Input<String?>? clientId,

  /// The configuration settings of the endpoints used for the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectConfig?>? openIdConnectConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCredential':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectClientCredentialV1,
            Map<String, dynamic>
          >(clientCredential, (value) => value.toMap()),
      'clientId': ?clientId,
      'openIdConnectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectConfig,
            Map<String, dynamic>
          >(openIdConnectConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCredential: pulumi.decodeOptionalObjectInput(
        map['clientCredential'],
        OpenIdConnectClientCredentialV1.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      openIdConnectConfiguration: pulumi.decodeOptionalObjectInput(
        map['openIdConnectConfiguration'],
        OpenIdConnectConfig.fromMap,
      ),
    );
  }
}
