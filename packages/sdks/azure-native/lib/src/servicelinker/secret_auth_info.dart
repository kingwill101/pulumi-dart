import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference_secret_info.dart';
import 'key_vault_secret_uri_secret_info.dart';
import 'value_secret_info.dart';

/// The authentication info when authType is secret
class const SecretAuthInfo({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<dynamic>? authMode,

  /// The authentication type.
  /// Expected value is 'secret'.
  required final pulumi.Input<String> authType,

  /// Username or account name for secret auth.
  final pulumi.Input<String?>? name,

  /// Password or key vault secret for secret auth.
  final pulumi.Input<dynamic>? secretInfo,
}) {
  /// Typed view of [secretInfo].
  pulumi.Output<SecretAuthInfoSecretInfoUnion?>? get secretInfoValue =>
      switch (secretInfo) {
        null => null,
        final input => pulumi.decodeUnionInput<SecretAuthInfoSecretInfoUnion?>(
          input,
          (value) => value == null
              ? null
              : SecretAuthInfoSecretInfoUnion.fromValue(value),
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
      authMode: pulumi.decodeOptionalInput(map['authMode'], (value) => value),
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
sealed class SecretAuthInfoSecretInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecretAuthInfoSecretInfoUnion item => item,
    KeyVaultSecretReferenceSecretInfo item =>
      SecretAuthInfoSecretInfoUnionAsKeyVaultSecretReferenceSecretInfo(item),
    KeyVaultSecretUriSecretInfo item =>
      SecretAuthInfoSecretInfoUnionAsKeyVaultSecretUriSecretInfo(item),
    ValueSecretInfo item => SecretAuthInfoSecretInfoUnionAsValueSecretInfo(
      item,
    ),
    Map map => pulumi.decodeObject(map, SecretAuthInfoSecretInfoUnion.fromMap),
    _ => throw FormatException('Invalid SecretAuthInfoSecretInfoUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['secretType']) {
    'keyVaultSecretReference' =>
      SecretAuthInfoSecretInfoUnionAsKeyVaultSecretReferenceSecretInfo(
        KeyVaultSecretReferenceSecretInfo.fromMap(map),
      ),
    'keyVaultSecretUri' =>
      SecretAuthInfoSecretInfoUnionAsKeyVaultSecretUriSecretInfo(
        KeyVaultSecretUriSecretInfo.fromMap(map),
      ),
    'rawValue' => SecretAuthInfoSecretInfoUnionAsValueSecretInfo(
      ValueSecretInfo.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SecretAuthInfoSecretInfoUnion discriminator',
    ),
  };
}

final class const SecretAuthInfoSecretInfoUnionAsKeyVaultSecretReferenceSecretInfo(
  final KeyVaultSecretReferenceSecretInfo value,
) extends SecretAuthInfoSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'secretType': 'keyVaultSecretReference',
    ...value.toMap(),
  };
}

final class const SecretAuthInfoSecretInfoUnionAsKeyVaultSecretUriSecretInfo(
  final KeyVaultSecretUriSecretInfo value,
) extends SecretAuthInfoSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'secretType': 'keyVaultSecretUri',
    ...value.toMap(),
  };
}

final class const SecretAuthInfoSecretInfoUnionAsValueSecretInfo(
  final ValueSecretInfo value,
) extends SecretAuthInfoSecretInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'secretType': 'rawValue', ...value.toMap()};
}
