// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A WebLinkedService that uses client certificate based authentication to communicate with an HTTP endpoint. This scheme follows mutual authentication; the server must also provide valid credentials to the client.
class const WebClientCertificateAuthenticationResponse({
  /// Type of authentication used to connect to the web table source.
  /// Expected value is 'ClientCertificate'.
  required final pulumi.Input<String> authenticationType,

  /// Password for the PFX file.
  required final pulumi.Input<dynamic> password,

  /// Base64-encoded contents of a PFX file.
  required final pulumi.Input<dynamic> pfx,

  /// The URL of the web service endpoint, e.g. https://www.microsoft.com . Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'password': password,
      'pfx': pfx,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], (value) => value),
      pfx: pulumi.decodeInput(map['pfx'], (value) => value),
      url: pulumi.decodeInput(map['url'], (value) => value),
    );
  }
}
