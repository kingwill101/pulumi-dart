import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference_secret_info_response.dart';
import 'key_vault_secret_uri_secret_info_response.dart';
import 'value_secret_info_response.dart';

/// The authentication info when authType is secret
class const SecretAuthInfoResponse({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<String?>? authMode,

  /// The authentication type.
  /// Expected value is 'secret'.
  required final pulumi.Input<String> authType,

  /// Username or account name for secret auth.
  final pulumi.Input<String?>? name,

  /// Password or key vault secret for secret auth.
  final pulumi.Input<dynamic>? secretInfo,
}) {
  /// Typed view of [secretInfo].
  pulumi.Output<SecretAuthInfoResponseSecretInfoUnion?>? get secretInfoValue =>
      switch (secretInfo) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SecretAuthInfoResponseSecretInfoUnion?>(
            input,
            (value) => value == null
                ? null
                : SecretAuthInfoResponseSecretInfoUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'authType': authType,
      'name': ?name,
      'secretInfo': ?secretInfo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretInfo: pulumi.decodeOptionalInput(
        map['secretInfo'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'secretType' wire property.
sealed class SecretAuthInfoResponseSecretInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecretAuthInfoResponseSecretInfoUnion item => item,
    KeyVaultSecretReferenceSecretInfoResponse item =>
      SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretReferenceSecretInfoResponse(
        item,
      ),
    KeyVaultSecretUriSecretInfoResponse item =>
      SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretUriSecretInfoResponse(
        item,
      ),
    ValueSecretInfoResponse item =>
      SecretAuthInfoResponseSecretInfoUnionAsValueSecretInfoResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SecretAuthInfoResponseSecretInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SecretAuthInfoResponseSecretInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['secretType']) {
    'keyVaultSecretReference' =>
      SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretReferenceSecretInfoResponse(
        KeyVaultSecretReferenceSecretInfoResponse.fromMap(map),
      ),
    'keyVaultSecretUri' =>
      SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretUriSecretInfoResponse(
        KeyVaultSecretUriSecretInfoResponse.fromMap(map),
      ),
    'rawValue' =>
      SecretAuthInfoResponseSecretInfoUnionAsValueSecretInfoResponse(
        ValueSecretInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SecretAuthInfoResponseSecretInfoUnion discriminator',
    ),
  };
}

final class const SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretReferenceSecretInfoResponse(
  final KeyVaultSecretReferenceSecretInfoResponse value,
) extends SecretAuthInfoResponseSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'secretType': 'keyVaultSecretReference',
    ...value.toMap(),
  };
}

final class const SecretAuthInfoResponseSecretInfoUnionAsKeyVaultSecretUriSecretInfoResponse(
  final KeyVaultSecretUriSecretInfoResponse value,
) extends SecretAuthInfoResponseSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'secretType': 'keyVaultSecretUri',
    ...value.toMap(),
  };
}

final class const SecretAuthInfoResponseSecretInfoUnionAsValueSecretInfoResponse(
  final ValueSecretInfoResponse value,
) extends SecretAuthInfoResponseSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'secretType': 'rawValue', ...value.toMap()};
}
