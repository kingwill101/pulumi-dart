import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_authentication_response.dart';
import 'client_cert_authentication_response.dart';
import 'oauth_authentication_response.dart';

class const HttpRequestResponse({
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
  pulumi.Output<HttpRequestResponseAuthenticationUnion?>?
  get authenticationValue => switch (authentication) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<HttpRequestResponseAuthenticationUnion?>(
        input,
        (value) => value == null
            ? null
            : HttpRequestResponseAuthenticationUnion.fromValue(value),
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
sealed class HttpRequestResponseAuthenticationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HttpRequestResponseAuthenticationUnion item => item,
    OAuthAuthenticationResponse item =>
      HttpRequestResponseAuthenticationUnionAsOAuthAuthenticationResponse(item),
    BasicAuthenticationResponse item =>
      HttpRequestResponseAuthenticationUnionAsBasicAuthenticationResponse(item),
    ClientCertAuthenticationResponse item =>
      HttpRequestResponseAuthenticationUnionAsClientCertAuthenticationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HttpRequestResponseAuthenticationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HttpRequestResponseAuthenticationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ActiveDirectoryOAuth' =>
      HttpRequestResponseAuthenticationUnionAsOAuthAuthenticationResponse(
        OAuthAuthenticationResponse.fromMap(map),
      ),
    'Basic' =>
      HttpRequestResponseAuthenticationUnionAsBasicAuthenticationResponse(
        BasicAuthenticationResponse.fromMap(map),
      ),
    'ClientCertificate' =>
      HttpRequestResponseAuthenticationUnionAsClientCertAuthenticationResponse(
        ClientCertAuthenticationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HttpRequestResponseAuthenticationUnion discriminator',
    ),
  };
}

final class const HttpRequestResponseAuthenticationUnionAsOAuthAuthenticationResponse(
  final OAuthAuthenticationResponse value,
) extends HttpRequestResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ActiveDirectoryOAuth',
    ...value.toMap(),
  };
}

final class const HttpRequestResponseAuthenticationUnionAsBasicAuthenticationResponse(
  final BasicAuthenticationResponse value,
) extends HttpRequestResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Basic', ...value.toMap()};
}

final class const HttpRequestResponseAuthenticationUnionAsClientCertAuthenticationResponse(
  final ClientCertAuthenticationResponse value,
) extends HttpRequestResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ClientCertificate',
    ...value.toMap(),
  };
}
