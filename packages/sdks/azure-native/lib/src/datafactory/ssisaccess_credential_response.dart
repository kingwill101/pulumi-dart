import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';

/// SSIS access credential.
class const SSISAccessCredentialResponse({
  /// Domain for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> domain,

  /// Password for windows authentication.
  required final pulumi.Input<dynamic> password,

  /// UseName for windows authentication. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> userName,
}) {
  /// Typed view of [password].
  pulumi.Output<SSISAccessCredentialResponsePasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<SSISAccessCredentialResponsePasswordUnion>(
        password,
        SSISAccessCredentialResponsePasswordUnion.fromValue,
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
sealed class SSISAccessCredentialResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SSISAccessCredentialResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SSISAccessCredentialResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SSISAccessCredentialResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SSISAccessCredentialResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SSISAccessCredentialResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SSISAccessCredentialResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SSISAccessCredentialResponsePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SSISAccessCredentialResponsePasswordUnion discriminator',
    ),
  };
}

final class const SSISAccessCredentialResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SSISAccessCredentialResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SSISAccessCredentialResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SSISAccessCredentialResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
