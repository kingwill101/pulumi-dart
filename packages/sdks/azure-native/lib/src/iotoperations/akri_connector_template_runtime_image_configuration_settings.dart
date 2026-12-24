import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_container_registry.dart';
import 'akri_connectors_digest.dart';
import 'akri_connectors_registry_endpoint_ref.dart';
import 'akri_connectors_tag.dart';

/// AkriConnectorTemplateRuntimeImageConfiguration properties.
class const AkriConnectorTemplateRuntimeImageConfigurationSettings({
  /// The image name without any registry reference, tag or digest.
  required final pulumi.Input<String> imageName,

  /// The pull policy of the image.
  final pulumi.Input<dynamic>? imagePullPolicy,

  /// The registry settings for the image. You can omit this field if using the default docker hub repository or using a local image.
  final pulumi.Input<dynamic>? registrySettings,

  /// The number of replicas to be set up.
  final pulumi.Input<int?>? replicas,

  /// Optional image tag or digest. If not specified, the default tag is `latest`.
  final pulumi.Input<dynamic>? tagDigestSettings,
}) {
  /// Typed view of [registrySettings].
  pulumi.Output<
    AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion?
  >?
  get registrySettingsValue => switch (registrySettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [tagDigestSettings].
  pulumi.Output<
    AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion?
  >?
  get tagDigestSettingsValue => switch (tagDigestSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion.fromValue(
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
        (value) => value,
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
sealed class AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion
    item =>
      item,
    AkriConnectorsContainerRegistry item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsContainerRegistry(
        item,
      ),
    AkriConnectorsRegistryEndpointRef item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRef(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['registrySettingsType']) {
    'ContainerRegistry' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsContainerRegistry(
        AkriConnectorsContainerRegistry.fromMap(map),
      ),
    'RegistryEndpointRef' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRef(
        AkriConnectorsRegistryEndpointRef.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsContainerRegistry(
  final AkriConnectorsContainerRegistry value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'ContainerRegistry',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnionAsAkriConnectorsRegistryEndpointRef(
  final AkriConnectorsRegistryEndpointRef value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsRegistrySettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'registrySettingsType': 'RegistryEndpointRef',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'tagDigestType' wire property.
sealed class AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion
    item =>
      item,
    AkriConnectorsDigest item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsDigest(
        item,
      ),
    AkriConnectorsTag item =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsTag(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['tagDigestType']) {
    'Digest' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsDigest(
        AkriConnectorsDigest.fromMap(map),
      ),
    'Tag' =>
      AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsTag(
        AkriConnectorsTag.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsDigest(
  final AkriConnectorsDigest value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'tagDigestType': 'Digest', ...value.toMap()};
}

final class const AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnionAsAkriConnectorsTag(
  final AkriConnectorsTag value,
) extends
    AkriConnectorTemplateRuntimeImageConfigurationSettingsTagDigestSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'tagDigestType': 'Tag', ...value.toMap()};
}
