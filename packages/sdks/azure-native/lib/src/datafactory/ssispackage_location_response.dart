import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';
import 'ssisaccess_credential_response.dart';
import 'ssischild_package_response.dart';

/// SSIS package location.
class const SSISPackageLocationResponse({
  /// The package access credential.
  final pulumi.Input<SSISAccessCredentialResponse?>? accessCredential,

  /// The embedded child package list.
  final pulumi.Input<List<SSISChildPackageResponse>?>? childPackages,

  /// The configuration file access credential.
  final pulumi.Input<SSISAccessCredentialResponse?>?
  configurationAccessCredential,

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
  final pulumi.Input<String?>? type,
}) {
  /// Typed view of [packagePassword].
  pulumi.Output<SSISPackageLocationResponsePackagePasswordUnion?>?
  get packagePasswordValue => switch (packagePassword) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SSISPackageLocationResponsePackagePasswordUnion?>(
        input,
        (value) => value == null
            ? null
            : SSISPackageLocationResponsePackagePasswordUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredentialResponse,
            Map<String, dynamic>
          >(accessCredential, (value) => value.toMap()),
      'childPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SSISChildPackageResponse>,
            List<Map<String, dynamic>>
          >(
            childPackages,
            (value) =>
                pulumi.Input.encodeList<
                  SSISChildPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationAccessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredentialResponse,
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
        SSISAccessCredentialResponse.fromMap,
      ),
      childPackages: pulumi.decodeOptionalInput(
        map['childPackages'],
        (value) =>
            pulumi.decodeObjectList(value, SSISChildPackageResponse.fromMap),
      ),
      configurationAccessCredential: pulumi.decodeOptionalObjectInput(
        map['configurationAccessCredential'],
        SSISAccessCredentialResponse.fromMap,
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SSISPackageLocationResponsePackagePasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SSISPackageLocationResponsePackagePasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      SSISPackageLocationResponsePackagePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      SSISPackageLocationResponsePackagePasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SSISPackageLocationResponsePackagePasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SSISPackageLocationResponsePackagePasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      SSISPackageLocationResponsePackagePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      SSISPackageLocationResponsePackagePasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SSISPackageLocationResponsePackagePasswordUnion discriminator',
    ),
  };
}

final class const SSISPackageLocationResponsePackagePasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends SSISPackageLocationResponsePackagePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const SSISPackageLocationResponsePackagePasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends SSISPackageLocationResponsePackagePasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
