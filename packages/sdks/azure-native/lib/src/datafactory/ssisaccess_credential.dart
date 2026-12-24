import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';

/// SSIS access credential.
class const SSISAccessCredential({
  /// Domain for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> domain,

  /// Password for windows authentication.
  required final pulumi.Input<dynamic> password,

  /// UseName for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> userName,
}) {
  /// Typed view of [password].
  pulumi.Output<SSISAccessCredentialPasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<SSISAccessCredentialPasswordUnion>(
        password,
        SSISAccessCredentialPasswordUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'password': password,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], (value) => value),
      password: pulumi.decodeInput(map['password'], (value) => value),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SSISAccessCredentialPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SSISAccessCredentialPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SSISAccessCredentialPasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => SSISAccessCredentialPasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(
      map,
      SSISAccessCredentialPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SSISAccessCredentialPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SSISAccessCredentialPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SSISAccessCredentialPasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SSISAccessCredentialPasswordUnion discriminator',
    ),
  };
}

final class const SSISAccessCredentialPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SSISAccessCredentialPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SSISAccessCredentialPasswordUnionAsSecureString(
  final SecureString value,
) extends SSISAccessCredentialPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
