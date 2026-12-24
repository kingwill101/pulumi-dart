import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_result_user_source_info_response.dart';
import 'custom_container_user_source_info_response.dart';
import 'deployment_instance_response.dart';
import 'deployment_settings_response.dart';
import 'jar_uploaded_user_source_info_response.dart';
import 'net_core_zip_uploaded_user_source_info_response.dart';
import 'source_uploaded_user_source_info_response.dart';
import 'uploaded_user_source_info_response.dart';
import 'war_uploaded_user_source_info_response.dart';

/// Deployment resource properties payload
class const DeploymentResourcePropertiesResponse({
  /// Indicates whether the Deployment is active
  final pulumi.Input<bool?>? active,

  /// Deployment settings of the Deployment
  final pulumi.Input<DeploymentSettingsResponse?>? deploymentSettings,

  /// Collection of instances belong to the Deployment
  required final pulumi.Input<List<DeploymentInstanceResponse>> instances,

  /// Provisioning state of the Deployment
  required final pulumi.Input<String> provisioningState,

  /// Uploaded source information of the deployment.
  final pulumi.Input<dynamic>? source,

  /// Status of the Deployment
  required final pulumi.Input<String> status,
}) {
  /// Typed view of [source].
  pulumi.Output<DeploymentResourcePropertiesResponseSourceUnion?>?
  get sourceValue => switch (source) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<DeploymentResourcePropertiesResponseSourceUnion?>(
        input,
        (value) => value == null
            ? null
            : DeploymentResourcePropertiesResponseSourceUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'deploymentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsResponse,
            Map<String, dynamic>
          >(deploymentSettings, (value) => value.toMap()),
      'instances':
          pulumi.Input.mapInputValue<
            List<DeploymentInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'source': ?source,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      deploymentSettings: pulumi.decodeOptionalObjectInput(
        map['deploymentSettings'],
        DeploymentSettingsResponse.fromMap,
      ),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentInstanceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DeploymentResourcePropertiesResponseSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DeploymentResourcePropertiesResponseSourceUnion item => item,
    BuildResultUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
        item,
      ),
    CustomContainerUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
        item,
      ),
    JarUploadedUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
        item,
      ),
    NetCoreZipUploadedUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
        item,
      ),
    SourceUploadedUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
        item,
      ),
    UploadedUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
        item,
      ),
    WarUploadedUserSourceInfoResponse item =>
      DeploymentResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DeploymentResourcePropertiesResponseSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DeploymentResourcePropertiesResponseSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BuildResult' =>
      DeploymentResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
        BuildResultUserSourceInfoResponse.fromMap(map),
      ),
    'Container' =>
      DeploymentResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
        CustomContainerUserSourceInfoResponse.fromMap(map),
      ),
    'Jar' =>
      DeploymentResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
        JarUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'NetCoreZip' =>
      DeploymentResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
        NetCoreZipUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'Source' =>
      DeploymentResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
        SourceUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'UploadedUserSourceInfo' =>
      DeploymentResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
        UploadedUserSourceInfoResponse.fromMap(map),
      ),
    'War' =>
      DeploymentResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
        WarUploadedUserSourceInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DeploymentResourcePropertiesResponseSourceUnion discriminator',
    ),
  };
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
  final BuildResultUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BuildResult', ...value.toMap()};
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
  final CustomContainerUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
  final JarUploadedUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jar', ...value.toMap()};
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
  final NetCoreZipUploadedUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetCoreZip', ...value.toMap()};
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
  final SourceUploadedUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Source', ...value.toMap()};
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
  final UploadedUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'UploadedUserSourceInfo',
    ...value.toMap(),
  };
}

final class const DeploymentResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
  final WarUploadedUserSourceInfoResponse value,
) extends DeploymentResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'War', ...value.toMap()};
}
