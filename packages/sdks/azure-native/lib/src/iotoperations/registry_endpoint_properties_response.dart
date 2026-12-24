import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_anonymous_authentication_response.dart';
import 'registry_endpoint_artifact_pull_secret_authentication_response.dart';
import 'registry_endpoint_system_assigned_identity_authentication_response.dart';
import 'registry_endpoint_trusted_settings_response.dart';
import 'registry_endpoint_user_assigned_identity_authentication_response.dart';

/// RegistryEndpoint properties
class const RegistryEndpointPropertiesResponse({
  /// The authentication settings for the Azure Container Registry.
  required final pulumi.Input<dynamic> authentication,

  /// The Container Registry endpoint hostname.
  required final pulumi.Input<String> host,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Trust settings for the registry endpoint
  final pulumi.Input<RegistryEndpointTrustedSettingsResponse?>? trustSettings,
}) {
  /// Typed view of [authentication].
  pulumi.Output<RegistryEndpointPropertiesResponseAuthenticationUnion>
  get authenticationValue => pulumi
      .decodeUnionInput<RegistryEndpointPropertiesResponseAuthenticationUnion>(
        authentication,
        RegistryEndpointPropertiesResponseAuthenticationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'host': host,
      'provisioningState': provisioningState,
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEndpointTrustedSettingsResponse,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        RegistryEndpointTrustedSettingsResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'method' wire property.
sealed class RegistryEndpointPropertiesResponseAuthenticationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RegistryEndpointPropertiesResponseAuthenticationUnion item => item,
    RegistryEndpointAnonymousAuthenticationResponse item =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointAnonymousAuthenticationResponse(
        item,
      ),
    RegistryEndpointArtifactPullSecretAuthenticationResponse item =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthenticationResponse(
        item,
      ),
    RegistryEndpointSystemAssignedIdentityAuthenticationResponse item =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthenticationResponse(
        item,
      ),
    RegistryEndpointUserAssignedIdentityAuthenticationResponse item =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthenticationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RegistryEndpointPropertiesResponseAuthenticationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RegistryEndpointPropertiesResponseAuthenticationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['method']) {
    'Anonymous' =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointAnonymousAuthenticationResponse(
        RegistryEndpointAnonymousAuthenticationResponse.fromMap(map),
      ),
    'ArtifactPullSecret' =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthenticationResponse(
        RegistryEndpointArtifactPullSecretAuthenticationResponse.fromMap(map),
      ),
    'SystemAssignedManagedIdentity' =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthenticationResponse(
        RegistryEndpointSystemAssignedIdentityAuthenticationResponse.fromMap(
          map,
        ),
      ),
    'UserAssignedManagedIdentity' =>
      RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthenticationResponse(
        RegistryEndpointUserAssignedIdentityAuthenticationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RegistryEndpointPropertiesResponseAuthenticationUnion discriminator',
    ),
  };
}

final class const RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointAnonymousAuthenticationResponse(
  final RegistryEndpointAnonymousAuthenticationResponse value,
) extends RegistryEndpointPropertiesResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {'method': 'Anonymous', ...value.toMap()};
}

final class const RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointArtifactPullSecretAuthenticationResponse(
  final RegistryEndpointArtifactPullSecretAuthenticationResponse value,
) extends RegistryEndpointPropertiesResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'ArtifactPullSecret',
    ...value.toMap(),
  };
}

final class const RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointSystemAssignedIdentityAuthenticationResponse(
  final RegistryEndpointSystemAssignedIdentityAuthenticationResponse value,
) extends RegistryEndpointPropertiesResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'SystemAssignedManagedIdentity',
    ...value.toMap(),
  };
}

final class const RegistryEndpointPropertiesResponseAuthenticationUnionAsRegistryEndpointUserAssignedIdentityAuthenticationResponse(
  final RegistryEndpointUserAssignedIdentityAuthenticationResponse value,
) extends RegistryEndpointPropertiesResponseAuthenticationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'method': 'UserAssignedManagedIdentity',
    ...value.toMap(),
  };
}
