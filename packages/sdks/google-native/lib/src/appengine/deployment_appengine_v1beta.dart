// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_info.dart';
import 'cloud_build_options_appengine_v1beta.dart';
import 'container_info_appengine_v1beta.dart';
import 'zip_info_appengine_v1beta.dart';

/// Code and application artifacts used to deploy a version to App Engine.
class const DeploymentAppengineV1beta({
  /// Google Cloud Build build information. Only applicable for instances running in the App Engine flexible environment.
  final pulumi.Input<BuildInfo?>? build,

  /// Options for any Google Cloud Build builds created as a part of this deployment.These options will only be used if a new build is created, such as when deploying to the App Engine flexible environment using files or zip.
  final pulumi.Input<CloudBuildOptionsAppengineV1beta?>? cloudBuildOptions,

  /// The Docker image for the container that runs the version. Only applicable for instances running in the App Engine flexible environment.
  final pulumi.Input<ContainerInfoAppengineV1beta?>? container,

  /// Manifest of the files stored in Google Cloud Storage that are included as part of this version. All files must be readable using the credentials supplied with this call.
  final pulumi.Input<Map<String, String>?>? files,

  /// The zip file for this deployment, if this is a zip deployment.
  final pulumi.Input<ZipInfoAppengineV1beta?>? zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'build':
          ?pulumi.Input.mapOptionalInputValue<BuildInfo, Map<String, dynamic>>(
            build,
            (value) => value.toMap(),
          ),
      'cloudBuildOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CloudBuildOptionsAppengineV1beta,
            Map<String, dynamic>
          >(cloudBuildOptions, (value) => value.toMap()),
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerInfoAppengineV1beta,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'files': ?files,
      'zip':
          ?pulumi.Input.mapOptionalInputValue<
            ZipInfoAppengineV1beta,
            Map<String, dynamic>
          >(zip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeOptionalObjectInput(map['build'], BuildInfo.fromMap),
      cloudBuildOptions: pulumi.decodeOptionalObjectInput(
        map['cloudBuildOptions'],
        CloudBuildOptionsAppengineV1beta.fromMap,
      ),
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        ContainerInfoAppengineV1beta.fromMap,
      ),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zip: pulumi.decodeOptionalObjectInput(
        map['zip'],
        ZipInfoAppengineV1beta.fromMap,
      ),
    );
  }
}
