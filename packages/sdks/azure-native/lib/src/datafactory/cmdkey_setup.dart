import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';

/// The custom setup of running cmdkey commands.
class const CmdkeySetup({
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
  pulumi.Output<CmdkeySetupPasswordUnion> get passwordValue =>
      pulumi.decodeUnionInput<CmdkeySetupPasswordUnion>(
        password,
        CmdkeySetupPasswordUnion.fromValue,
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
sealed class CmdkeySetupPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CmdkeySetupPasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      CmdkeySetupPasswordUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => CmdkeySetupPasswordUnionAsSecureString(item),
    Map map => pulumi.decodeObject(map, CmdkeySetupPasswordUnion.fromMap),
    _ => throw FormatException('Invalid CmdkeySetupPasswordUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      CmdkeySetupPasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => CmdkeySetupPasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CmdkeySetupPasswordUnion discriminator',
    ),
  };
}

final class const CmdkeySetupPasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends CmdkeySetupPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const CmdkeySetupPasswordUnionAsSecureString(
  final SecureString value,
) extends CmdkeySetupPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
