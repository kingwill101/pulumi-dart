// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A WebLinkedService that uses anonymous authentication to communicate with an HTTP endpoint.
class const WebAnonymousAuthenticationResponse({
  /// Type of authentication used to connect to the web table source.
  /// Expected value is 'Anonymous'.
  required final pulumi.Input<String> authenticationType,

  /// The URL of the web service endpoint, e.g. https://www.microsoft.com . Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], (value) => value),
    );
  }
}
