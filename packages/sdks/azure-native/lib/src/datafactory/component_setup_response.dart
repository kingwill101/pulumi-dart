import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'secure_string_response.dart';

/// The custom setup of installing 3rd party components.
class const ComponentSetupResponse({
  /// The name of the 3rd party component.
  required final pulumi.Input<String> componentName,

  /// The license key to activate the component.
  final pulumi.Input<dynamic>? licenseKey,

  /// The type of custom setup.
  /// Expected value is 'ComponentSetup'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [licenseKey].
  pulumi.Output<ComponentSetupResponseLicenseKeyUnion?>? get licenseKeyValue =>
      switch (licenseKey) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ComponentSetupResponseLicenseKeyUnion?>(
            input,
            (value) => value == null
                ? null
                : ComponentSetupResponseLicenseKeyUnion.fromValue(value),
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
sealed class ComponentSetupResponseLicenseKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ComponentSetupResponseLicenseKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      ComponentSetupResponseLicenseKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      ComponentSetupResponseLicenseKeyUnionAsSecureStringResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ComponentSetupResponseLicenseKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ComponentSetupResponseLicenseKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      ComponentSetupResponseLicenseKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      ComponentSetupResponseLicenseKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ComponentSetupResponseLicenseKeyUnion discriminator',
    ),
  };
}

final class const ComponentSetupResponseLicenseKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends ComponentSetupResponseLicenseKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const ComponentSetupResponseLicenseKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends ComponentSetupResponseLicenseKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
