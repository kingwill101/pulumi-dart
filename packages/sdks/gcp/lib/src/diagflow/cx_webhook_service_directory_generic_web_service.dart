// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_webhook_service_directory_generic_web_service_oauth_config.dart';
import 'cx_webhook_service_directory_generic_web_service_secret_versions_for_request_header.dart';
import 'cx_webhook_service_directory_generic_web_service_service_account_auth_config.dart';

class const CxWebhookServiceDirectoryGenericWebService({
  /// Specifies a list of allowed custom CA certificates (in DER format) for
  /// HTTPS verification. This overrides the default SSL trust store. If this
  /// is empty or unspecified, Dialogflow will use Google's default trust store
  /// to verify certificates.
  /// N.B. Make sure the HTTPS server certificates are signed with "subject alt
  /// name". For instance a certificate can be self-signed using the following
  /// command,
  /// openssl x509 -req -days 200 -in example.com.csr \
  /// -signkey example.com.key \
  /// -out example.com.crt \
  /// -extfile &lt;(printf "\nsubjectAltName='DNS:www.example.com'")
  final pulumi.Input<List<String>?>? allowedCaCerts,

  /// HTTP method for the flexible webhook calls. Standard webhook always uses
  /// POST.
  /// Possible values are: `POST`, `GET`, `HEAD`, `PUT`, `DELETE`, `PATCH`, `OPTIONS`.
  final pulumi.Input<String?>? httpMethod,

  /// Represents configuration of OAuth client credential flow for 3rd party
  /// API authentication.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookServiceDirectoryGenericWebServiceOauthConfig?>?
  oauthConfig,

  /// Maps the values extracted from specific fields of the flexible webhook
  /// response into session parameters.
  /// - Key: session parameter name
  /// - Value: field path in the webhook response
  final pulumi.Input<Map<String, String>?>? parameterMapping,

  /// Defines a custom JSON object as request body to send to flexible webhook.
  final pulumi.Input<String?>? requestBody,

  /// The HTTP request headers to send together with webhook requests.
  final pulumi.Input<Map<String, String>?>? requestHeaders,

  /// The SecretManager secret version resource storing the username:password
  /// pair for HTTP Basic authentication.
  /// Format: `projects/{project}/secrets/{secret}/versions/{version}`
  final pulumi.Input<String?>? secretVersionForUsernamePassword,

  /// The HTTP request headers to send together with webhook requests. Header
  /// values are stored in SecretManager secret versions.
  /// When the same header name is specified in both `requestHeaders` and
  /// `secretVersionsForRequestHeaders`, the value in
  /// `secretVersionsForRequestHeaders` will be used.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CxWebhookServiceDirectoryGenericWebServiceSecretVersionsForRequestHeader
    >?
  >?
  secretVersionsForRequestHeaders,

  /// Configuration for authentication using a service account.
  /// Structure is documented below.
  final pulumi.Input<
    CxWebhookServiceDirectoryGenericWebServiceServiceAccountAuthConfig?
  >?
  serviceAccountAuthConfig,

  /// Indicate the auth token type generated from the [Diglogflow service
  /// agent](https://cloud.google.com/iam/docs/service-agents#dialogflow-service-agent).
  /// The generated token is sent in the Authorization header.
  /// Possible values are: `NONE`, `ID_TOKEN`, `ACCESS_TOKEN`.
  final pulumi.Input<String?>? serviceAgentAuth,

  /// The webhook URI for receiving POST requests. It must use https protocol.
  required final pulumi.Input<String> uri,

  /// Type of the webhook.
  /// Possible values are: `STANDARD`, `FLEXIBLE`.
  final pulumi.Input<String?>? webhookType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCaCerts': ?allowedCaCerts,
      'httpMethod': ?httpMethod,
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookServiceDirectoryGenericWebServiceOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'parameterMapping': ?parameterMapping,
      'requestBody': ?requestBody,
      'requestHeaders': ?requestHeaders,
      'secretVersionForUsernamePassword': ?secretVersionForUsernamePassword,
      'secretVersionsForRequestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxWebhookServiceDirectoryGenericWebServiceSecretVersionsForRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            secretVersionsForRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  CxWebhookServiceDirectoryGenericWebServiceSecretVersionsForRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookServiceDirectoryGenericWebServiceServiceAccountAuthConfig,
            Map<String, dynamic>
          >(serviceAccountAuthConfig, (value) => value.toMap()),
      'serviceAgentAuth': ?serviceAgentAuth,
      'uri': uri,
      'webhookType': ?webhookType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCaCerts: pulumi.decodeOptionalInput(
        map['allowedCaCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        CxWebhookServiceDirectoryGenericWebServiceOauthConfig.fromMap,
      ),
      parameterMapping: pulumi.decodeOptionalInput(
        map['parameterMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        pulumi.decodeString,
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretVersionForUsernamePassword: pulumi.decodeOptionalInput(
        map['secretVersionForUsernamePassword'],
        pulumi.decodeString,
      ),
      secretVersionsForRequestHeaders: pulumi.decodeOptionalInput(
        map['secretVersionsForRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          CxWebhookServiceDirectoryGenericWebServiceSecretVersionsForRequestHeader
              .fromMap,
        ),
      ),
      serviceAccountAuthConfig: pulumi.decodeOptionalObjectInput(
        map['serviceAccountAuthConfig'],
        CxWebhookServiceDirectoryGenericWebServiceServiceAccountAuthConfig
            .fromMap,
      ),
      serviceAgentAuth: pulumi.decodeOptionalInput(
        map['serviceAgentAuth'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      webhookType: pulumi.decodeOptionalInput(
        map['webhookType'],
        pulumi.decodeString,
      ),
    );
  }
}
