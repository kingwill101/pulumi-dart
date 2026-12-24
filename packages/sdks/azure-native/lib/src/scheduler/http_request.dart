import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_authentication.dart';
import 'client_cert_authentication.dart';
import 'oauth_authentication.dart';

class const HttpRequest({
  /// Gets or sets the authentication method of the request.
  final pulumi.Input<dynamic>? authentication,

  /// Gets or sets the request body.
  final pulumi.Input<String?>? body,

  /// Gets or sets the headers.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Gets or sets the method of the request.
  final pulumi.Input<String?>? method,

  /// Gets or sets the URI of the request.
  final pulumi.Input<String?>? uri,
}) {
  /// Typed view of [authentication].
  pulumi.Output<HttpRequestAuthenticationUnion?>? get authenticationValue =>
      switch (authentication) {
        null => null,
        final input => pulumi.decodeUnionInput<HttpRequestAuthenticationUnion?>(
          input,
          (value) => value == null
              ? null
              : HttpRequestAuthenticationUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication,
      'body': ?body,
      'headers': ?headers,
      'method': ?method,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        (value) => value,
      ),
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class HttpRequestAuthenticationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HttpRequestAuthenticationUnion item => item,
    OAuthAuthentication item =>
      HttpRequestAuthenticationUnionAsOAuthAuthentication(item),
    BasicAuthentication item =>
      HttpRequestAuthenticationUnionAsBasicAuthentication(item),
    ClientCertAuthentication item =>
      HttpRequestAuthenticationUnionAsClientCertAuthentication(item),
    Map map => pulumi.decodeObject(map, HttpRequestAuthenticationUnion.fromMap),
    _ => throw FormatException('Invalid HttpRequestAuthenticationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ActiveDirectoryOAuth' =>
      HttpRequestAuthenticationUnionAsOAuthAuthentication(
        OAuthAuthentication.fromMap(map),
      ),
    'Basic' => HttpRequestAuthenticationUnionAsBasicAuthentication(
      BasicAuthentication.fromMap(map),
    ),
    'ClientCertificate' =>
      HttpRequestAuthenticationUnionAsClientCertAuthentication(
        ClientCertAuthentication.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HttpRequestAuthenticationUnion discriminator',
    ),
  };
}

final class const HttpRequestAuthenticationUnionAsOAuthAuthentication(
  final OAuthAuthentication value,
) extends HttpRequestAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ActiveDirectoryOAuth',
    ...value.toMap(),
  };
}

final class const HttpRequestAuthenticationUnionAsBasicAuthentication(
  final BasicAuthentication value,
) extends HttpRequestAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Basic', ...value.toMap()};
}

final class const HttpRequestAuthenticationUnionAsClientCertAuthentication(
  final ClientCertAuthentication value,
) extends HttpRequestAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ClientCertificate',
    ...value.toMap(),
  };
}
