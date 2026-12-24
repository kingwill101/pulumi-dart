import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_anonymous_authentication.dart';
import 'registry_endpoint_artifact_pull_secret_authentication.dart';
import 'registry_endpoint_system_assigned_identity_authentication.dart';
import 'registry_endpoint_trusted_settings.dart';
import 'registry_endpoint_user_assigned_identity_authentication.dart';

/// RegistryEndpoint properties
class const RegistryEndpointProperties({
  /// The authentication settings for the Azure Container Registry.
  required final pulumi.Input<dynamic> authentication,

  /// The Container Registry endpoint hostname.
  required final pulumi.Input<String> host,

  /// Trust settings for the registry endpoint
  final pulumi.Input<RegistryEndpointTrustedSettings?>? trustSettings,
}) {
  /// Typed view of [authentication].
  pulumi.Output<RegistryEndpointPropertiesAuthenticationUnion>
  get authenticationValue =>
      pulumi.decodeUnionInput<RegistryEndpointPropertiesAuthenticationUnion>(
        authentication,
        RegistryEndpointPropertiesAuthenticationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'host': host,
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEndpointTrustedSettings,
            Map<String, dynamic>
          >(trustSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        (value) => value,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        RegistryEndpointTrustedSettings.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'method' wire property.
sealed class RegistryEndpointPropertiesAuthenticationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RegistryEndpointPropertiesAuthenticationUnion item => item,
    RegistryEndpointAnonymousAuthentication item =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointAnonymousAuthentication(
        item,
      ),
    RegistryEndpointArtifactPullSecretAuthentication item =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthentication(
        item,
      ),
    RegistryEndpointSystemAssignedIdentityAuthentication item =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthentication(
        item,
      ),
    RegistryEndpointUserAssignedIdentityAuthentication item =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthentication(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RegistryEndpointPropertiesAuthenticationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RegistryEndpointPropertiesAuthenticationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['method']) {
    'Anonymous' =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointAnonymousAuthentication(
        RegistryEndpointAnonymousAuthentication.fromMap(map),
      ),
    'ArtifactPullSecret' =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthentication(
        RegistryEndpointArtifactPullSecretAuthentication.fromMap(map),
      ),
    'SystemAssignedManagedIdentity' =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthentication(
        RegistryEndpointSystemAssignedIdentityAuthentication.fromMap(map),
      ),
    'UserAssignedManagedIdentity' =>
      RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthentication(
        RegistryEndpointUserAssignedIdentityAuthentication.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RegistryEndpointPropertiesAuthenticationUnion discriminator',
    ),
  };
}

final class const RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointAnonymousAuthentication(
  final RegistryEndpointAnonymousAuthentication value,
) extends RegistryEndpointPropertiesAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {'method': 'Anonymous', ...value.toMap()};
}

final class const RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthentication(
  final RegistryEndpointArtifactPullSecretAuthentication value,
) extends RegistryEndpointPropertiesAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'ArtifactPullSecret',
    ...value.toMap(),
  };
}

final class const RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthentication(
  final RegistryEndpointSystemAssignedIdentityAuthentication value,
) extends RegistryEndpointPropertiesAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'SystemAssignedManagedIdentity',
    ...value.toMap(),
  };
}

final class const RegistryEndpointPropertiesAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthentication(
  final RegistryEndpointUserAssignedIdentityAuthentication value,
) extends RegistryEndpointPropertiesAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'UserAssignedManagedIdentity',
    ...value.toMap(),
  };
}
