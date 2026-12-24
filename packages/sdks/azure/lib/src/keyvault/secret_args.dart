// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_secret_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_keyvault_secret_secret_args_doc}
class const SecretArgs({
  /// Specifies the content type for the Key Vault Secret.
  final pulumi.Input<String?>? contentType,

  /// Expiration UTC datetime (Y-m-d'T'H:M:S'Z').
  final pulumi.Input<String?>? expirationDate,

  /// The ID of the Key Vault where the Secret should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// Specifies the name of the Key Vault Secret. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
  final pulumi.Input<String?>? notBeforeDate,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the value of the Key Vault Secret. Changing this will create a new version of the Key Vault Secret.
  final pulumi.Input<String?>? value,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Specifies the value of the Key Vault Secret. Changing this will create a new version of the Key Vault Secret.
  ///
  /// &gt; **Note:** One of `value` or `valueWo` must be specified.
  final pulumi.Input<String?>? valueWo,

  /// An integer value used to trigger an update for `valueWo`. This property should be incremented when updating `valueWo`.
  ///
  /// &gt; **Note:** Key Vault strips newlines. To preserve newlines in multi-line secrets try replacing them with `\n` or by base 64 encoding them with `replace(file("mySecretFile"), "/\n/", "\n")` or `base64encode(file("mySecretFile"))`, respectively.
  final pulumi.Input<int?>? valueWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'expirationDate': ?expirationDate,
      'keyVaultId': keyVaultId,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'tags': ?tags,
      'value': ?value,
      'valueWo': ?valueWo,
      'valueWoVersion': ?valueWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptionalInput(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueWo: pulumi.decodeOptionalInput(map['valueWo'], pulumi.decodeString),
      valueWoVersion: pulumi.decodeOptionalInput(
        map['valueWoVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
