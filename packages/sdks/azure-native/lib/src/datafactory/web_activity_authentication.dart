import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'credential_reference.dart';
import 'secure_string.dart';

/// Web activity authentication properties.
class const WebActivityAuthentication({
  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReference?>? credential,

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
  pulumi.Output<WebActivityAuthenticationPasswordUnion?>? get passwordValue =>
      switch (password) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<WebActivityAuthenticationPasswordUnion?>(
            input,
            (value) => value == null
                ? null
                : WebActivityAuthenticationPasswordUnion.fromValue(value),
          ),
      };

  /// Typed view of [pfx].
  pulumi.Output<WebActivityAuthenticationPfxUnion?>? get pfxValue =>
      switch (pfx) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<WebActivityAuthenticationPfxUnion?>(
            input,
            (value) => value == null
                ? null
                : WebActivityAuthenticationPfxUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReference,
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
        CredentialReference.fromMap,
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
sealed class WebActivityAuthenticationPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebActivityAuthenticationPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      WebActivityAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => WebActivityAuthenticationPasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      WebActivityAuthenticationPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebActivityAuthenticationPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebActivityAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => WebActivityAuthenticationPasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown WebActivityAuthenticationPasswordUnion discriminator',
    ),
  };
}

final class const WebActivityAuthenticationPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends WebActivityAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebActivityAuthenticationPasswordUnionAsSecureString(
  final SecureString value,
) extends WebActivityAuthenticationPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class WebActivityAuthenticationPfxUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebActivityAuthenticationPfxUnion item => item,
    AzureKeyVaultSecretReference item =>
      WebActivityAuthenticationPfxUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => WebActivityAuthenticationPfxUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      WebActivityAuthenticationPfxUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebActivityAuthenticationPfxUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      WebActivityAuthenticationPfxUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => WebActivityAuthenticationPfxUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown WebActivityAuthenticationPfxUnion discriminator',
    ),
  };
}

final class const WebActivityAuthenticationPfxUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends WebActivityAuthenticationPfxUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const WebActivityAuthenticationPfxUnionAsSecureString(
  final SecureString value,
) extends WebActivityAuthenticationPfxUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
