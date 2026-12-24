import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';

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
  /// Typed view of [password].
  pulumi.Output<WebBasicAuthenticationResponsePasswordUnion>
  get passwordValue =>
      pulumi.decodeUnionInput<WebBasicAuthenticationResponsePasswordUnion>(
        password,
        WebBasicAuthenticationResponsePasswordUnion.fromValue,
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class WebBasicAuthenticationResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebBasicAuthenticationResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      WebBasicAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      WebBasicAuthenticationResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      WebBasicAuthenticationResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebBasicAuthenticationResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebBasicAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      WebBasicAuthenticationResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebBasicAuthenticationResponsePasswordUnion discriminator',
    ),
  };
}

final class const WebBasicAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends WebBasicAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebBasicAuthenticationResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends WebBasicAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
