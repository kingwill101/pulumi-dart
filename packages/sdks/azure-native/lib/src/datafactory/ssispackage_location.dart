import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';
import 'ssisaccess_credential.dart';
import 'ssischild_package.dart';

/// SSIS package location.
class const SSISPackageLocation({
  /// The package access credential.
  final pulumi.Input<SSISAccessCredential?>? accessCredential,

  /// The embedded child package list.
  final pulumi.Input<List<SSISChildPackage>?>? childPackages,

  /// The configuration file access credential.
  final pulumi.Input<SSISAccessCredential?>? configurationAccessCredential,

  /// The configuration file of the package execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? configurationPath,

  /// The embedded package content. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? packageContent,

  /// The embedded package last modified date.
  final pulumi.Input<String?>? packageLastModifiedDate,

  /// The package name.
  final pulumi.Input<String?>? packageName,

  /// Password of the package.
  final pulumi.Input<dynamic>? packagePassword,

  /// The SSIS package path. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? packagePath,

  /// The type of SSIS package location.
  final pulumi.Input<dynamic>? type,
}) {
  /// Typed view of [packagePassword].
  pulumi.Output<SSISPackageLocationPackagePasswordUnion?>?
  get packagePasswordValue => switch (packagePassword) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SSISPackageLocationPackagePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : SSISPackageLocationPackagePasswordUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredential,
            Map<String, dynamic>
          >(accessCredential, (value) => value.toMap()),
      'childPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SSISChildPackage>,
            List<Map<String, dynamic>>
          >(
            childPackages,
            (value) =>
                pulumi.Input.encodeList<SSISChildPackage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'configurationAccessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredential,
            Map<String, dynamic>
          >(configurationAccessCredential, (value) => value.toMap()),
      'configurationPath': ?configurationPath,
      'packageContent': ?packageContent,
      'packageLastModifiedDate': ?packageLastModifiedDate,
      'packageName': ?packageName,
      'packagePassword': ?packagePassword,
      'packagePath': ?packagePath,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessCredential: pulumi.decodeOptionalObjectInput(
        map['accessCredential'],
        SSISAccessCredential.fromMap,
      ),
      childPackages: pulumi.decodeOptionalInput(
        map['childPackages'],
        (value) => pulumi.decodeObjectList(value, SSISChildPackage.fromMap),
      ),
      configurationAccessCredential: pulumi.decodeOptionalObjectInput(
        map['configurationAccessCredential'],
        SSISAccessCredential.fromMap,
      ),
      configurationPath: pulumi.decodeOptionalInput(
        map['configurationPath'],
        (value) => value,
      ),
      packageContent: pulumi.decodeOptionalInput(
        map['packageContent'],
        (value) => value,
      ),
      packageLastModifiedDate: pulumi.decodeOptionalInput(
        map['packageLastModifiedDate'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packagePassword: pulumi.decodeOptionalInput(
        map['packagePassword'],
        (value) => value,
      ),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SSISPackageLocationPackagePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SSISPackageLocationPackagePasswordUnion item => item,
    AzureKeyVaultSecretReference item =>
      SSISPackageLocationPackagePasswordUnionAsAzureKeyVaultSecretReference(
        item,
      ),
    SecureString item => SSISPackageLocationPackagePasswordUnionAsSecureString(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      SSISPackageLocationPackagePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SSISPackageLocationPackagePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SSISPackageLocationPackagePasswordUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => SSISPackageLocationPackagePasswordUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SSISPackageLocationPackagePasswordUnion discriminator',
    ),
  };
}

final class const SSISPackageLocationPackagePasswordUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends SSISPackageLocationPackagePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SSISPackageLocationPackagePasswordUnionAsSecureString(
  final SecureString value,
) extends SSISPackageLocationPackagePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
