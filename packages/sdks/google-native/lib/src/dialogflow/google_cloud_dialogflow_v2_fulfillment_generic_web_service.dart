// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configuration for a generic web service. Dialogflow supports two mechanisms for authentications: - Basic authentication with username and password. - Authentication with additional authentication headers. More information could be found at: https://cloud.google.com/dialogflow/docs/fulfillment-configure.
class const GoogleCloudDialogflowV2FulfillmentGenericWebService({
  /// Optional. Indicates if generic web service is created through Cloud Functions integration. Defaults to false. is_cloud_function is deprecated. Cloud functions can be configured by its uri as a regular web service now.
  final pulumi.Input<bool?>? isCloudFunction,

  /// Optional. The password for HTTP Basic authentication.
  final pulumi.Input<String?>? password,

  /// Optional. The HTTP request headers to send together with fulfillment requests.
  final pulumi.Input<Map<String, String>?>? requestHeaders,

  /// The fulfillment URI for receiving POST requests. It must use https protocol.
  required final pulumi.Input<String> uri,

  /// Optional. The user name for HTTP Basic authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCloudFunction': ?isCloudFunction,
      'password': ?password,
      'requestHeaders': ?requestHeaders,
      'uri': uri,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCloudFunction: pulumi.decodeOptionalInput(
        map['isCloudFunction'],
        pulumi.decodeBool,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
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
    );
  }
}
