import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference.dart';
import 'secure_string.dart';

/// The custom setup of installing 3rd party components.
class const ComponentSetup({
  /// The name of the 3rd party component.
  required final pulumi.Input<String> componentName,

  /// The license key to activate the component.
  final pulumi.Input<dynamic>? licenseKey,

  /// The type of custom setup.
  /// Expected value is 'ComponentSetup'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [licenseKey].
  pulumi.Output<ComponentSetupLicenseKeyUnion?>? get licenseKeyValue =>
      switch (licenseKey) {
        null => null,
        final input => pulumi.decodeUnionInput<ComponentSetupLicenseKeyUnion?>(
          input,
          (value) => value == null
              ? null
              : ComponentSetupLicenseKeyUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'licenseKey': ?licenseKey,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      licenseKey: pulumi.decodeOptionalInput(
        map['licenseKey'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ComponentSetupLicenseKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ComponentSetupLicenseKeyUnion item => item,
    AzureKeyVaultSecretReference item =>
      ComponentSetupLicenseKeyUnionAsAzureKeyVaultSecretReference(item),
    SecureString item => ComponentSetupLicenseKeyUnionAsSecureString(item),
    Map map => pulumi.decodeObject(map, ComponentSetupLicenseKeyUnion.fromMap),
    _ => throw FormatException('Invalid ComponentSetupLicenseKeyUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ComponentSetupLicenseKeyUnionAsAzureKeyVaultSecretReference(
        AzureKeyVaultSecretReference.fromMap(map),
      ),
    'SecureString' => ComponentSetupLicenseKeyUnionAsSecureString(
      SecureString.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ComponentSetupLicenseKeyUnion discriminator',
    ),
  };
}

final class const ComponentSetupLicenseKeyUnionAsAzureKeyVaultSecretReference(
  final AzureKeyVaultSecretReference value,
) extends ComponentSetupLicenseKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ComponentSetupLicenseKeyUnionAsSecureString(
  final SecureString value,
) extends ComponentSetupLicenseKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
