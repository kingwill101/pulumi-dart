// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_auth_parameters_oauth_client_parameters.dart';
import 'event_connection_auth_parameters_oauth_oauth_http_parameters.dart';

class const EventConnectionAuthParametersOauth({
  /// The URL to the authorization endpoint.
  required final pulumi.Input<String> authorizationEndpoint,

  /// Contains the client parameters for OAuth authorization. Contains the following two parameters.
  final pulumi.Input<EventConnectionAuthParametersOauthClientParameters?>?
  clientParameters,

  /// A password for the authorization. Created and stored in AWS Secrets Manager.
  required final pulumi.Input<String> httpMethod,

  /// OAuth HTTP Parameters are additional credentials used to sign the request to the authorization endpoint to exchange the OAuth Client information for an access token. Secret values are stored and managed by AWS Secrets Manager. A maximum of 1 are allowed. Documented below.
  required final pulumi.Input<
    EventConnectionAuthParametersOauthOauthHttpParameters
  >
  oauthHttpParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': authorizationEndpoint,
      'clientParameters':
          ?pulumi.Input.mapOptionalInputValue<
            EventConnectionAuthParametersOauthClientParameters,
            Map<String, dynamic>
          >(clientParameters, (value) => value.toMap()),
      'httpMethod': httpMethod,
      'oauthHttpParameters':
          pulumi.Input.mapInputValue<
            EventConnectionAuthParametersOauthOauthHttpParameters,
            Map<String, dynamic>
          >(oauthHttpParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      clientParameters: pulumi.decodeOptionalObjectInput(
        map['clientParameters'],
        EventConnectionAuthParametersOauthClientParameters.fromMap,
      ),
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      oauthHttpParameters: pulumi.decodeObjectInput(
        map['oauthHttpParameters'],
        EventConnectionAuthParametersOauthOauthHttpParameters.fromMap,
      ),
    );
  }
}
