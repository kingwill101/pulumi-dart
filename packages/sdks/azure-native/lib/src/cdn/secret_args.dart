import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_first_party_managed_certificate_parameters.dart';
import 'customer_certificate_parameters.dart';
import 'managed_certificate_parameters.dart';
import 'url_signing_key_parameters.dart';

/// {@template pulumi_cdn_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_cdn_secret_args_doc}
class const SecretArgs({
  /// object which contains secret parameters
  final pulumi.Input<dynamic>? parameters,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Secret under the profile.
  final pulumi.Input<String?>? secretName,
}) {
  /// Typed view of [parameters].
  pulumi.Output<SecretArgsParametersUnion?>? get parametersValue =>
      switch (parameters) {
        null => null,
        final input => pulumi.decodeUnionInput<SecretArgsParametersUnion?>(
          input,
          (value) =>
              value == null ? null : SecretArgsParametersUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class SecretArgsParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecretArgsParametersUnion item => item,
    AzureFirstPartyManagedCertificateParameters item =>
      SecretArgsParametersUnionAsAzureFirstPartyManagedCertificateParameters(
        item,
      ),
    CustomerCertificateParameters item =>
      SecretArgsParametersUnionAsCustomerCertificateParameters(item),
    ManagedCertificateParameters item =>
      SecretArgsParametersUnionAsManagedCertificateParameters(item),
    UrlSigningKeyParameters item =>
      SecretArgsParametersUnionAsUrlSigningKeyParameters(item),
    Map map => pulumi.decodeObject(map, SecretArgsParametersUnion.fromMap),
    _ => throw FormatException('Invalid SecretArgsParametersUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureFirstPartyManagedCertificate' =>
      SecretArgsParametersUnionAsAzureFirstPartyManagedCertificateParameters(
        AzureFirstPartyManagedCertificateParameters.fromMap(map),
      ),
    'CustomerCertificate' =>
      SecretArgsParametersUnionAsCustomerCertificateParameters(
        CustomerCertificateParameters.fromMap(map),
      ),
    'ManagedCertificate' =>
      SecretArgsParametersUnionAsManagedCertificateParameters(
        ManagedCertificateParameters.fromMap(map),
      ),
    'UrlSigningKey' => SecretArgsParametersUnionAsUrlSigningKeyParameters(
      UrlSigningKeyParameters.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SecretArgsParametersUnion discriminator',
    ),
  };
}

final class const SecretArgsParametersUnionAsAzureFirstPartyManagedCertificateParameters(
  final AzureFirstPartyManagedCertificateParameters value,
) extends SecretArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFirstPartyManagedCertificate',
    ...value.toMap(),
  };
}

final class const SecretArgsParametersUnionAsCustomerCertificateParameters(
  final CustomerCertificateParameters value,
) extends SecretArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomerCertificate',
    ...value.toMap(),
  };
}

final class const SecretArgsParametersUnionAsManagedCertificateParameters(
  final ManagedCertificateParameters value,
) extends SecretArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ManagedCertificate',
    ...value.toMap(),
  };
}

final class const SecretArgsParametersUnionAsUrlSigningKeyParameters(
  final UrlSigningKeyParameters value,
) extends SecretArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'UrlSigningKey', ...value.toMap()};
}
