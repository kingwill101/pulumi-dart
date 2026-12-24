import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_certificate_properties.dart';
import 'key_vault_certificate_properties.dart';

/// {@template pulumi_appplatform_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_appplatform_certificate_args_doc}
class const CertificateArgs({
  /// The name of the certificate resource.
  final pulumi.Input<String?>? certificateName,

  /// Properties of the certificate resource payload.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<CertificateArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<CertificateArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : CertificateArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CertificateArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CertificateArgsPropertiesUnion item => item,
    ContentCertificateProperties item =>
      CertificateArgsPropertiesUnionAsContentCertificateProperties(item),
    KeyVaultCertificateProperties item =>
      CertificateArgsPropertiesUnionAsKeyVaultCertificateProperties(item),
    Map map => pulumi.decodeObject(map, CertificateArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid CertificateArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ContentCertificate' =>
      CertificateArgsPropertiesUnionAsContentCertificateProperties(
        ContentCertificateProperties.fromMap(map),
      ),
    'KeyVaultCertificate' =>
      CertificateArgsPropertiesUnionAsKeyVaultCertificateProperties(
        KeyVaultCertificateProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CertificateArgsPropertiesUnion discriminator',
    ),
  };
}

final class const CertificateArgsPropertiesUnionAsContentCertificateProperties(
  final ContentCertificateProperties value,
) extends CertificateArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ContentCertificate',
    ...value.toMap(),
  };
}

final class const CertificateArgsPropertiesUnionAsKeyVaultCertificateProperties(
  final KeyVaultCertificateProperties value,
) extends CertificateArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'KeyVaultCertificate',
    ...value.toMap(),
  };
}
