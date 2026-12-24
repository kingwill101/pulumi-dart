// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'username_password_credentials_response.dart';
import 'x509_credentials_response.dart';

/// Definition of the client authentication mechanism to the host.
class HostAuthenticationResponse {
  /// Defines the method to authenticate the user of the client at the server.
  final pulumi.Input<String> method;

  /// Defines the username and password references when UsernamePassword user authentication mode is selected.
  final pulumi.Input<UsernamePasswordCredentialsResponse?>?
  usernamePasswordCredentials;

  /// Defines the certificate reference when Certificate user authentication mode is selected.
  final pulumi.Input<X509CredentialsResponse?>? x509Credentials;

  /// Creates a new [HostAuthenticationResponse].
  /// [method] Defines the method to authenticate the user of the client at the server.
  /// [usernamePasswordCredentials] Defines the username and password references when UsernamePassword user authentication mode is selected.
  /// [x509Credentials] Defines the certificate reference when Certificate user authentication mode is selected.
  new({
    pulumi.Input<String>? method,
    this.usernamePasswordCredentials,
    this.x509Credentials,
  }) : method = method ?? pulumi.Input.fromValue('Certificate');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'usernamePasswordCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            UsernamePasswordCredentialsResponse,
            Map<String, dynamic>
          >(usernamePasswordCredentials, (value) => value.toMap()),
      'x509Credentials':
          ?pulumi.Input.mapOptionalInputValue<
            X509CredentialsResponse,
            Map<String, dynamic>
          >(x509Credentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      usernamePasswordCredentials: pulumi.decodeOptionalObjectInput(
        map['usernamePasswordCredentials'],
        UsernamePasswordCredentialsResponse.fromMap,
      ),
      x509Credentials: pulumi.decodeOptionalObjectInput(
        map['x509Credentials'],
        X509CredentialsResponse.fromMap,
      ),
    );
  }
}
