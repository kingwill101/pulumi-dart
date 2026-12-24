import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';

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
  /// Typed view of [password].
  pulumi.Output<WebClientCertificateAuthenticationResponsePasswordUnion>
  get passwordValue =>
      pulumi.decodeUnionInput<
        WebClientCertificateAuthenticationResponsePasswordUnion
      >(
        password,
        WebClientCertificateAuthenticationResponsePasswordUnion.fromValue,
      );

  /// Typed view of [pfx].
  pulumi.Output<WebClientCertificateAuthenticationResponsePfxUnion>
  get pfxValue => pulumi
      .decodeUnionInput<WebClientCertificateAuthenticationResponsePfxUnion>(
        pfx,
        WebClientCertificateAuthenticationResponsePfxUnion.fromValue,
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
sealed class WebClientCertificateAuthenticationResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebClientCertificateAuthenticationResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      WebClientCertificateAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      WebClientCertificateAuthenticationResponsePasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebClientCertificateAuthenticationResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebClientCertificateAuthenticationResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebClientCertificateAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      WebClientCertificateAuthenticationResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebClientCertificateAuthenticationResponsePasswordUnion discriminator',
    ),
  };
}

final class const WebClientCertificateAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends WebClientCertificateAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebClientCertificateAuthenticationResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends WebClientCertificateAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class WebClientCertificateAuthenticationResponsePfxUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebClientCertificateAuthenticationResponsePfxUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      WebClientCertificateAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      WebClientCertificateAuthenticationResponsePfxUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebClientCertificateAuthenticationResponsePfxUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebClientCertificateAuthenticationResponsePfxUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebClientCertificateAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      WebClientCertificateAuthenticationResponsePfxUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebClientCertificateAuthenticationResponsePfxUnion discriminator',
    ),
  };
}

final class const WebClientCertificateAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends WebClientCertificateAuthenticationResponsePfxUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebClientCertificateAuthenticationResponsePfxUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends WebClientCertificateAuthenticationResponsePfxUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
