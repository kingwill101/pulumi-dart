// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configuration for a generic web service.
class const GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse({
  /// Optional. Specifies a list of allowed custom CA certificates (in DER format) for HTTPS verification. This overrides the default SSL trust store. If this is empty or unspecified, Dialogflow will use Google's default trust store to verify certificates. N.B. Make sure the HTTPS server certificates are signed with "subject alt name". For instance a certificate can be self-signed using the following command, ``` openssl x509 -req -days 200 -in example.com.csr \ -signkey example.com.key \ -out example.com.crt \ -extfile &lt;(printf "\nsubjectAltName='DNS:www.example.com'") ```
  required final pulumi.Input<List<String>> allowedCaCerts,

  /// Optional. HTTP method for the flexible webhook calls. Standard webhook always uses POST.
  required final pulumi.Input<String> httpMethod,

  /// Optional. Maps the values extracted from specific fields of the flexible webhook response into session parameters. - Key: session parameter name - Value: field path in the webhook response
  required final pulumi.Input<Map<String, String>> parameterMapping,

  /// The password for HTTP Basic authentication.
  required final pulumi.Input<String> password,

  /// Optional. Defines a custom JSON object as request body to send to flexible webhook.
  required final pulumi.Input<String> requestBody,

  /// The HTTP request headers to send together with webhook requests.
  required final pulumi.Input<Map<String, String>> requestHeaders,

  /// The webhook URI for receiving POST requests. It must use https protocol.
  required final pulumi.Input<String> uri,

  /// The user name for HTTP Basic authentication.
  required final pulumi.Input<String> username,

  /// Optional. Type of the webhook.
  required final pulumi.Input<String> webhookType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCaCerts': allowedCaCerts,
      'httpMethod': httpMethod,
      'parameterMapping': parameterMapping,
      'password': password,
      'requestBody': requestBody,
      'requestHeaders': requestHeaders,
      'uri': uri,
      'username': username,
      'webhookType': webhookType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCaCerts: pulumi.decodeInput(
        map['allowedCaCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      parameterMapping: pulumi.decodeInput(
        map['parameterMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      requestBody: pulumi.decodeInput(map['requestBody'], pulumi.decodeString),
      requestHeaders: pulumi.decodeInput(
        map['requestHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      webhookType: pulumi.decodeInput(map['webhookType'], pulumi.decodeString),
    );
  }
}
