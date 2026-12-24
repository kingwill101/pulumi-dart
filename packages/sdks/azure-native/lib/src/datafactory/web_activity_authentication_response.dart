import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'secure_string_response.dart';

/// Web activity authentication properties.
class const WebActivityAuthenticationResponse({
  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Password for the PFX file or basic authentication / Secret when used for ServicePrincipal
  final pulumi.Input<dynamic>? password,

  /// Base64-encoded contents of a PFX file or Certificate when used for ServicePrincipal
  final pulumi.Input<dynamic>? pfx,

  /// Resource for which Azure Auth token will be requested when using MSI Authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? resource,

  /// Web activity authentication (Basic/ClientCertificate/MSI/ServicePrincipal)
  final pulumi.Input<String?>? type,

  /// TenantId for which Azure Auth token will be requested when using ServicePrincipal Authentication. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userTenant,

  /// Web activity authentication user name for basic authentication or ClientID when used for ServicePrincipal. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? username,
}) {
  /// Typed view of [password].
  pulumi.Output<WebActivityAuthenticationResponsePasswordUnion?>?
  get passwordValue => switch (password) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<WebActivityAuthenticationResponsePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : WebActivityAuthenticationResponsePasswordUnion.fromValue(value),
      ),
  };

  /// Typed view of [pfx].
  pulumi.Output<WebActivityAuthenticationResponsePfxUnion?>? get pfxValue =>
      switch (pfx) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<WebActivityAuthenticationResponsePfxUnion?>(
            input,
            (value) => value == null
                ? null
                : WebActivityAuthenticationResponsePfxUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'password': ?password,
      'pfx': ?pfx,
      'resource': ?resource,
      'type': ?type,
      'userTenant': ?userTenant,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      password: pulumi.decodeOptionalInput(map['password'], (value) => value),
      pfx: pulumi.decodeOptionalInput(map['pfx'], (value) => value),
      resource: pulumi.decodeOptionalInput(map['resource'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userTenant: pulumi.decodeOptionalInput(
        map['userTenant'],
        (value) => value,
      ),
      username: pulumi.decodeOptionalInput(map['username'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class WebActivityAuthenticationResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebActivityAuthenticationResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      WebActivityAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      WebActivityAuthenticationResponsePasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebActivityAuthenticationResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebActivityAuthenticationResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebActivityAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      WebActivityAuthenticationResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebActivityAuthenticationResponsePasswordUnion discriminator',
    ),
  };
}

final class const WebActivityAuthenticationResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends WebActivityAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebActivityAuthenticationResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends WebActivityAuthenticationResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class WebActivityAuthenticationResponsePfxUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebActivityAuthenticationResponsePfxUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      WebActivityAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      WebActivityAuthenticationResponsePfxUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      WebActivityAuthenticationResponsePfxUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebActivityAuthenticationResponsePfxUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebActivityAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      WebActivityAuthenticationResponsePfxUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebActivityAuthenticationResponsePfxUnion discriminator',
    ),
  };
}

final class const WebActivityAuthenticationResponsePfxUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends WebActivityAuthenticationResponsePfxUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebActivityAuthenticationResponsePfxUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends WebActivityAuthenticationResponsePfxUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
