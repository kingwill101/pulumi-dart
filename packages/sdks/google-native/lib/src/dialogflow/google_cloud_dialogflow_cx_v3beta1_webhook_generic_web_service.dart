// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service_http_method.dart';
import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service_webhook_type.dart';

/// Represents configuration for a generic web service.
class const GoogleCloudDialogflowCxV3beta1WebhookGenericWebService({
  /// Optional. Specifies a list of allowed custom CA certificates (in DER format) for HTTPS verification. This overrides the default SSL trust store. If this is empty or unspecified, Dialogflow will use Google's default trust store to verify certificates. N.B. Make sure the HTTPS server certificates are signed with "subject alt name". For instance a certificate can be self-signed using the following command, ``` openssl x509 -req -days 200 -in example.com.csr \ -signkey example.com.key \ -out example.com.crt \ -extfile &lt;(printf "\nsubjectAltName='DNS:www.example.com'") ```
  final pulumi.Input<List<String>?>? allowedCaCerts,

  /// Optional. HTTP method for the flexible webhook calls. Standard webhook always uses POST.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod?
  >?
  httpMethod,

  /// Optional. Maps the values extracted from specific fields of the flexible webhook response into session parameters. - Key: session parameter name - Value: field path in the webhook response
  final pulumi.Input<Map<String, String>?>? parameterMapping,

  /// The password for HTTP Basic authentication.
  final pulumi.Input<String?>? password,

  /// Optional. Defines a custom JSON object as request body to send to flexible webhook.
  final pulumi.Input<String?>? requestBody,

  /// The HTTP request headers to send together with webhook requests.
  final pulumi.Input<Map<String, String>?>? requestHeaders,

  /// The webhook URI for receiving POST requests. It must use https protocol.
  required final pulumi.Input<String> uri,

  /// The user name for HTTP Basic authentication.
  final pulumi.Input<String?>? username,

  /// Optional. Type of the webhook.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType?
  >?
  webhookType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCaCerts': ?allowedCaCerts,
      'httpMethod':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod,
            String
          >(httpMethod, (value) => value.wireValue),
      'parameterMapping': ?parameterMapping,
      'password': ?password,
      'requestBody': ?requestBody,
      'requestHeaders': ?requestHeaders,
      'uri': uri,
      'username': ?username,
      'webhookType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType,
            String
          >(webhookType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCaCerts: pulumi.decodeOptionalInput(
        map['allowedCaCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeEnumOptionalInput(
        map['httpMethod'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod
            .fromValue,
      ),
      parameterMapping: pulumi.decodeOptionalInput(
        map['parameterMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        pulumi.decodeString,
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      webhookType: pulumi.decodeEnumOptionalInput(
        map['webhookType'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType
            .fromValue,
      ),
    );
  }
}
