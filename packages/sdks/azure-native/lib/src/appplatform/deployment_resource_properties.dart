import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_result_user_source_info.dart';
import 'custom_container_user_source_info.dart';
import 'deployment_settings.dart';
import 'jar_uploaded_user_source_info.dart';
import 'net_core_zip_uploaded_user_source_info.dart';
import 'source_uploaded_user_source_info.dart';
import 'uploaded_user_source_info.dart';
import 'war_uploaded_user_source_info.dart';

/// Deployment resource properties payload
class const DeploymentResourceProperties({
  /// Indicates whether the Deployment is active
  final pulumi.Input<bool?>? active,

  /// Deployment settings of the Deployment
  final pulumi.Input<DeploymentSettings?>? deploymentSettings,

  /// Uploaded source information of the deployment.
  final pulumi.Input<dynamic>? source,
}) {
  /// Typed view of [source].
  pulumi.Output<DeploymentResourcePropertiesSourceUnion?>? get sourceValue =>
      switch (source) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DeploymentResourcePropertiesSourceUnion?>(
            input,
            (value) => value == null
                ? null
                : DeploymentResourcePropertiesSourceUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'deploymentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettings,
            Map<String, dynamic>
          >(deploymentSettings, (value) => value.toMap()),
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      deploymentSettings: pulumi.decodeOptionalObjectInput(
        map['deploymentSettings'],
        DeploymentSettings.fromMap,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DeploymentResourcePropertiesSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentResourcePropertiesSourceUnion item => item,
    BuildResultUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(item),
    CustomContainerUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(
        item,
      ),
    JarUploadedUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(item),
    NetCoreZipUploadedUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(
        item,
      ),
    SourceUploadedUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(
        item,
      ),
    UploadedUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsUploadedUserSourceInfo(item),
    WarUploadedUserSourceInfo item =>
      DeploymentResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(item),
    Map map => pulumi.decodeObject(
      map,
      DeploymentResourcePropertiesSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentResourcePropertiesSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BuildResult' =>
      DeploymentResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(
        BuildResultUserSourceInfo.fromMap(map),
      ),
    'Container' =>
      DeploymentResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(
        CustomContainerUserSourceInfo.fromMap(map),
      ),
    'Jar' => DeploymentResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(
      JarUploadedUserSourceInfo.fromMap(map),
    ),
    'NetCoreZip' =>
      DeploymentResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(
        NetCoreZipUploadedUserSourceInfo.fromMap(map),
      ),
    'Source' =>
      DeploymentResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(
        SourceUploadedUserSourceInfo.fromMap(map),
      ),
    'UploadedUserSourceInfo' =>
      DeploymentResourcePropertiesSourceUnionAsUploadedUserSourceInfo(
        UploadedUserSourceInfo.fromMap(map),
      ),
    'War' => DeploymentResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(
      WarUploadedUserSourceInfo.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DeploymentResourcePropertiesSourceUnion discriminator',
    ),
  };
}

final class const DeploymentResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(
  final BuildResultUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BuildResult', ...value.toMap()};
}

final class const DeploymentResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(
  final CustomContainerUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const DeploymentResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(
  final JarUploadedUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jar', ...value.toMap()};
}

final class const DeploymentResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(
  final NetCoreZipUploadedUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetCoreZip', ...value.toMap()};
}

final class const DeploymentResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(
  final SourceUploadedUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Source', ...value.toMap()};
}

final class const DeploymentResourcePropertiesSourceUnionAsUploadedUserSourceInfo(
  final UploadedUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'UploadedUserSourceInfo',
    ...value.toMap(),
  };
}

final class const DeploymentResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(
  final WarUploadedUserSourceInfo value,
) extends DeploymentResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'War', ...value.toMap()};
}
