import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';

/// The custom setup of running cmdkey commands.
class const CmdkeySetupResponse({
  /// The password of data source access.
  required final pulumi.Input<dynamic> password,

  /// The server name of data source access. Type: string.
  required final pulumi.Input<dynamic> targetName,

  /// The type of custom setup.
  /// Expected value is 'CmdkeySetup'.
  required final pulumi.Input<String> type,

  /// The user name of data source access. Type: string.
  required final pulumi.Input<dynamic> userName,
}) {
  /// Typed view of [password].
  pulumi.Output<CmdkeySetupResponsePasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<CmdkeySetupResponsePasswordUnion>(
        password,
        CmdkeySetupResponsePasswordUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'targetName': targetName,
      'type': type,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], (value) => value),
      targetName: pulumi.decodeInput(map['targetName'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CmdkeySetupResponsePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CmdkeySetupResponsePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      CmdkeySetupResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      CmdkeySetupResponsePasswordUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      CmdkeySetupResponsePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CmdkeySetupResponsePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      CmdkeySetupResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' => CmdkeySetupResponsePasswordUnionAsSecureStringResponse(
      SecureStringResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CmdkeySetupResponsePasswordUnion discriminator',
    ),
  };
}

final class const CmdkeySetupResponsePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends CmdkeySetupResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const CmdkeySetupResponsePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends CmdkeySetupResponsePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
