// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'username_password_credentials.dart';
import 'x509_credentials.dart';

/// Definition of the client authentication mechanism to the host.
class HostAuthentication {
  /// Defines the method to authenticate the user of the client at the server.
  final pulumi.Input<dynamic> method;

  /// Defines the username and password references when UsernamePassword user authentication mode is selected.
  final pulumi.Input<UsernamePasswordCredentials?>? usernamePasswordCredentials;

  /// Defines the certificate reference when Certificate user authentication mode is selected.
  final pulumi.Input<X509Credentials?>? x509Credentials;

  /// Creates a new [HostAuthentication].
  /// [method] Defines the method to authenticate the user of the client at the server.
  /// [usernamePasswordCredentials] Defines the username and password references when UsernamePassword user authentication mode is selected.
  /// [x509Credentials] Defines the certificate reference when Certificate user authentication mode is selected.
  new({
    pulumi.Input<dynamic>? method,
    this.usernamePasswordCredentials,
    this.x509Credentials,
  }) : method = method ?? pulumi.Input.fromValue('Certificate');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'usernamePasswordCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            UsernamePasswordCredentials,
            Map<String, dynamic>
          >(usernamePasswordCredentials, (value) => value.toMap()),
      'x509Credentials':
          ?pulumi.Input.mapOptionalInputValue<
            X509Credentials,
            Map<String, dynamic>
          >(x509Credentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], (value) => value),
      usernamePasswordCredentials: pulumi.decodeOptionalObjectInput(
        map['usernamePasswordCredentials'],
        UsernamePasswordCredentials.fromMap,
      ),
      x509Credentials: pulumi.decodeOptionalObjectInput(
        map['x509Credentials'],
        X509Credentials.fromMap,
      ),
    );
  }
}
