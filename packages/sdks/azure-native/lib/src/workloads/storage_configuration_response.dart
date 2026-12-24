import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_and_mount_file_share_configuration_response.dart';
import 'mount_file_share_configuration_response.dart';
import 'skip_file_share_configuration_response.dart';

/// Gets or sets the storage configuration.
class const StorageConfigurationResponse({
  /// The properties of the transport directory attached to the VIS. The default for transportFileShareConfiguration is the createAndMount flow if storage configuration is missing.
  final pulumi.Input<dynamic>? transportFileShareConfiguration,
}) {
  /// Typed view of [transportFileShareConfiguration].
  pulumi.Output<
    StorageConfigurationResponseTransportFileShareConfigurationUnion?
  >?
  get transportFileShareConfigurationValue =>
      switch (transportFileShareConfiguration) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            StorageConfigurationResponseTransportFileShareConfigurationUnion?
          >(
            input,
            (value) => value == null
                ? null
                : StorageConfigurationResponseTransportFileShareConfigurationUnion.fromValue(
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
sealed class StorageConfigurationResponseTransportFileShareConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StorageConfigurationResponseTransportFileShareConfigurationUnion item =>
      item,
    CreateAndMountFileShareConfigurationResponse item =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfigurationResponse(
        item,
      ),
    MountFileShareConfigurationResponse item =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsMountFileShareConfigurationResponse(
        item,
      ),
    SkipFileShareConfigurationResponse item =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsSkipFileShareConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StorageConfigurationResponseTransportFileShareConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StorageConfigurationResponseTransportFileShareConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'CreateAndMount' =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfigurationResponse(
        CreateAndMountFileShareConfigurationResponse.fromMap(map),
      ),
    'Mount' =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsMountFileShareConfigurationResponse(
        MountFileShareConfigurationResponse.fromMap(map),
      ),
    'Skip' =>
      StorageConfigurationResponseTransportFileShareConfigurationUnionAsSkipFileShareConfigurationResponse(
        SkipFileShareConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StorageConfigurationResponseTransportFileShareConfigurationUnion discriminator',
    ),
  };
}

final class const StorageConfigurationResponseTransportFileShareConfigurationUnionAsCreateAndMountFileShareConfigurationResponse(
  final CreateAndMountFileShareConfigurationResponse value,
) extends StorageConfigurationResponseTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'CreateAndMount',
    ...value.toMap(),
  };
}

final class const StorageConfigurationResponseTransportFileShareConfigurationUnionAsMountFileShareConfigurationResponse(
  final MountFileShareConfigurationResponse value,
) extends StorageConfigurationResponseTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Mount',
    ...value.toMap(),
  };
}

final class const StorageConfigurationResponseTransportFileShareConfigurationUnionAsSkipFileShareConfigurationResponse(
  final SkipFileShareConfigurationResponse value,
) extends StorageConfigurationResponseTransportFileShareConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Skip',
    ...value.toMap(),
  };
}
