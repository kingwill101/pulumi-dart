// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A WebLinkedService that uses basic authentication to communicate with an HTTP endpoint.
class const WebBasicAuthenticationResponse({
  /// Type of authentication used to connect to the web table source.
  /// Expected value is 'Basic'.
  required final pulumi.Input<String> authenticationType,

  /// The password for Basic authentication.
  required final pulumi.Input<dynamic> password,

  /// The URL of the web service endpoint, e.g. https://www.microsoft.com . Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// User name for Basic authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'password': password,
      'url': url,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], (value) => value),
      url: pulumi.decodeInput(map['url'], (value) => value),
      username: pulumi.decodeInput(map['username'], (value) => value),
    );
  }
}
