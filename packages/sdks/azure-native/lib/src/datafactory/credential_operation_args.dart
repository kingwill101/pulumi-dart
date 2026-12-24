import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_credential.dart';
import 'service_principal_credential.dart';

/// {@template pulumi_datafactory_credential_operation_args_doc}
/// The set of arguments for CredentialOperation.
/// {@endtemplate}
/// {@macro pulumi_datafactory_credential_operation_args_doc}
class const CredentialOperationArgs({
  /// Credential name
  final pulumi.Input<String?>? credentialName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Properties of credentials.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<CredentialOperationArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<CredentialOperationArgsPropertiesUnion>(
        properties,
        CredentialOperationArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': ?credentialName,
      'factoryName': factoryName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CredentialOperationArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CredentialOperationArgsPropertiesUnion item => item,
    ManagedIdentityCredential item =>
      CredentialOperationArgsPropertiesUnionAsManagedIdentityCredential(item),
    ServicePrincipalCredential item =>
      CredentialOperationArgsPropertiesUnionAsServicePrincipalCredential(item),
    Map map => pulumi.decodeObject(
      map,
      CredentialOperationArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CredentialOperationArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ManagedIdentity' =>
      CredentialOperationArgsPropertiesUnionAsManagedIdentityCredential(
        ManagedIdentityCredential.fromMap(map),
      ),
    'ServicePrincipal' =>
      CredentialOperationArgsPropertiesUnionAsServicePrincipalCredential(
        ServicePrincipalCredential.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CredentialOperationArgsPropertiesUnion discriminator',
    ),
  };
}

final class const CredentialOperationArgsPropertiesUnionAsManagedIdentityCredential(
  final ManagedIdentityCredential value,
) extends CredentialOperationArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManagedIdentity', ...value.toMap()};
}

final class const CredentialOperationArgsPropertiesUnionAsServicePrincipalCredential(
  final ServicePrincipalCredential value,
) extends CredentialOperationArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServicePrincipal',
    ...value.toMap(),
  };
}
