import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_container_registry_response.dart';
import 'akri_connectors_digest_response.dart';
import 'akri_connectors_registry_endpoint_ref_response.dart';
import 'akri_connectors_tag_response.dart';

/// AkriConnectorTemplateRuntimeImageConfiguration properties.
class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponse({
  /// The image name without any registry reference, tag or digest.
  required final pulumi.Input<String> imageName,

  /// The pull policy of the image.
  final pulumi.Input<String?>? imagePullPolicy,

  /// The registry settings for the image. You can omit this field if using the default docker hub repository or using a local image.
  final pulumi.Input<dynamic>? registrySettings,

  /// The number of replicas to be set up.
  final pulumi.Input<int?>? replicas,

  /// Optional image tag or digest. If not specified, the default tag is `latest`.
  final pulumi.Input<dynamic>? tagDigestSettings,
}) {
  /// Typed view of [registrySettings].
  pulumi.Output<
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion?
  >?
  get registrySettingsValue => switch (registrySettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [tagDigestSettings].
  pulumi.Output<
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion?
  >?
  get tagDigestSettingsValue => switch (tagDigestSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'imagePullPolicy': ?imagePullPolicy,
      'registrySettings': ?registrySettings,
      'replicas': ?replicas,
      'tagDigestSettings': ?tagDigestSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imagePullPolicy: pulumi.decodeOptionalInput(
        map['imagePullPolicy'],
        pulumi.decodeString,
      ),
      registrySettings: pulumi.decodeOptionalInput(
        map['registrySettings'],
        (value) => value,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      tagDigestSettings: pulumi.decodeOptionalInput(
        map['tagDigestSettings'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'registrySettingsType' wire property.
sealed class AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion
    item =>
      item,
    AkriConnectorsContainerRegistryResponse item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsContainerRegistryResponse(
        item,
      ),
    AkriConnectorsRegistryEndpointRefResponse item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRefResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['registrySettingsType']) {
    'ContainerRegistry' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsContainerRegistryResponse(
        AkriConnectorsContainerRegistryResponse.fromMap(map),
      ),
    'RegistryEndpointRef' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRefResponse(
        AkriConnectorsRegistryEndpointRefResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsContainerRegistryResponse(
  final AkriConnectorsContainerRegistryResponse value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'ContainerRegistry',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRefResponse(
  final AkriConnectorsRegistryEndpointRefResponse value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'RegistryEndpointRef',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'tagDigestType' wire property.
sealed class AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion
    item =>
      item,
    AkriConnectorsDigestResponse item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsDigestResponse(
        item,
      ),
    AkriConnectorsTagResponse item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsTagResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['tagDigestType']) {
    'Digest' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsDigestResponse(
        AkriConnectorsDigestResponse.fromMap(map),
      ),
    'Tag' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsTagResponse(
        AkriConnectorsTagResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsDigestResponse(
  final AkriConnectorsDigestResponse value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'tagDigestType': 'Digest', ...value.toMap()};
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnionAsAkriConnectorsTagResponse(
  final AkriConnectorsTagResponse value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsResponseTagDigestSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'tagDigestType': 'Tag', ...value.toMap()};
}
