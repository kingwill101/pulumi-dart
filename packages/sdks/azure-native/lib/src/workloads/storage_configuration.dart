import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_and_mount_file_share_configuration.dart';
import 'mount_file_share_configuration.dart';
import 'skip_file_share_configuration.dart';

/// Gets or sets the storage configuration.
class const StorageConfiguration({
  /// The properties of the transport directory attached to the VIS. The default for transportFileShareConfiguration is the createAndMount flow if storage configuration is missing.
  final pulumi.Input<dynamic>? transportFileShareConfiguration,
}) {
  /// Typed view of [transportFileShareConfiguration].
  pulumi.Output<StorageConfigurationTransportFileShareConfigurationUnion?>?
  get transportFileShareConfigurationValue =>
      switch (transportFileShareConfiguration) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            StorageConfigurationTransportFileShareConfigurationUnion?
          >(
            input,
            (value) => value == null
                ? null
                : StorageConfigurationTransportFileShareConfigurationUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transportFileShareConfiguration': ?transportFileShareConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transportFileShareConfiguration: pulumi.decodeOptionalInput(
        map['transportFileShareConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'configurationType' wire property.
sealed class StorageConfigurationTransportFileShareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StorageConfigurationTransportFileShareConfigurationUnion item => item,
    CreateAndMountFileShareConfiguration item =>
      StorageConfigurationTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfiguration(
        item,
      ),
    MountFileShareConfiguration item =>
      StorageConfigurationTransportFileShareConfigurationUnionAsMountFileShareConfiguration(
        item,
      ),
    SkipFileShareConfiguration item =>
      StorageConfigurationTransportFileShareConfigurationUnionAsSkipFileShareConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StorageConfigurationTransportFileShareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StorageConfigurationTransportFileShareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'CreateAndMount' =>
      StorageConfigurationTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfiguration(
        CreateAndMountFileShareConfiguration.fromMap(map),
      ),
    'Mount' =>
      StorageConfigurationTransportFileShareConfigurationUnionAsMountFileShareConfiguration(
        MountFileShareConfiguration.fromMap(map),
      ),
    'Skip' =>
      StorageConfigurationTransportFileShareConfigurationUnionAsSkipFileShareConfiguration(
        SkipFileShareConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StorageConfigurationTransportFileShareConfigurationUnion discriminator',
    ),
  };
}

final class const StorageConfigurationTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfiguration(
  final CreateAndMountFileShareConfiguration value,
) extends StorageConfigurationTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'CreateAndMount',
    ...value.toMap(),
  };
}

final class const StorageConfigurationTransportFileShareConfigurationUnionAsMountFileShareConfiguration(
  final MountFileShareConfiguration value,
) extends StorageConfigurationTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Mount',
    ...value.toMap(),
  };
}

final class const StorageConfigurationTransportFileShareConfigurationUnionAsSkipFileShareConfiguration(
  final SkipFileShareConfiguration value,
) extends StorageConfigurationTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Skip',
    ...value.toMap(),
  };
}
