import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';

/// A WebLinkedService that uses client certificate based authentication to communicate with an HTTP endpoint. This scheme follows mutual authentication; the server must also provide valid credentials to the client.
class const WebClientCertificateAuthentication({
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
  /// Typed view of [password].
  pulumi.Output<WebClientCertificateAuthenticationPasswordUnion>
  get passwordValue =>
      pulumi.decodeUnionInput<WebClientCertificateAuthenticationPasswordUnion>(
        password,
        WebClientCertificateAuthenticationPasswordUnion.fromValue,
      );

  /// Typed view of [pfx].
  pulumi.Output<WebClientCertificateAuthenticationPfxUnion> get pfxValue =>
      pulumi.decodeUnionInput<WebClientCertificateAuthenticationPfxUnion>(
        pfx,
        WebClientCertificateAuthenticationPfxUnion.fromValue,
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class WebClientCertificateAuthenticationPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebClientCertificateAuthenticationPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      WebClientCertificateAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      WebClientCertificateAuthenticationPasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      WebClientCertificateAuthenticationPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebClientCertificateAuthenticationPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebClientCertificateAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' =>
      WebClientCertificateAuthenticationPasswordUnionAsSecureString(
        SecureString.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebClientCertificateAuthenticationPasswordUnion discriminator',
    ),
  };
}

final class const WebClientCertificateAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends WebClientCertificateAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebClientCertificateAuthenticationPasswordUnionAsSecureString(
  final SecureString value,
) extends WebClientCertificateAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class WebClientCertificateAuthenticationPfxUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebClientCertificateAuthenticationPfxUnion item => item,
    AzureKeyVaultSecretReference item =>
      WebClientCertificateAuthenticationPfxUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item =>
      WebClientCertificateAuthenticationPfxUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      WebClientCertificateAuthenticationPfxUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebClientCertificateAuthenticationPfxUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebClientCertificateAuthenticationPfxUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => WebClientCertificateAuthenticationPfxUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown WebClientCertificateAuthenticationPfxUnion discriminator',
    ),
  };
}

final class const WebClientCertificateAuthenticationPfxUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends WebClientCertificateAuthenticationPfxUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebClientCertificateAuthenticationPfxUnionAsSecureString(
  final SecureString value,
) extends WebClientCertificateAuthenticationPfxUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
