import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';

/// A WebLinkedService that uses basic authentication to communicate with an HTTP endpoint.
class const WebBasicAuthentication({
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
  pulumi.Output<WebBasicAuthenticationPasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<WebBasicAuthenticationPasswordUnion>(
        password,
        WebBasicAuthenticationPasswordUnion.fromValue,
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
sealed class WebBasicAuthenticationPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebBasicAuthenticationPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      WebBasicAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => WebBasicAuthenticationPasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      WebBasicAuthenticationPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebBasicAuthenticationPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebBasicAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => WebBasicAuthenticationPasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown WebBasicAuthenticationPasswordUnion discriminator',
    ),
  };
}

final class const WebBasicAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends WebBasicAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebBasicAuthenticationPasswordUnionAsSecureString(
  final SecureString value,
) extends WebBasicAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
