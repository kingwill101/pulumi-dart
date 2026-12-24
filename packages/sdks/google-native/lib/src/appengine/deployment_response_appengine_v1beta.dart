// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_info_response.dart';
import 'cloud_build_options_response_appengine_v1beta.dart';
import 'container_info_response_appengine_v1beta.dart';
import 'zip_info_response_appengine_v1beta.dart';

/// Code and application artifacts used to deploy a version to App Engine.
class const DeploymentResponseAppengineV1beta({
  /// Google Cloud Build build information. Only applicable for instances running in the App Engine flexible environment.
  required final pulumi.Input<BuildInfoResponse> build,

  /// Options for any Google Cloud Build builds created as a part of this deployment.These options will only be used if a new build is created, such as when deploying to the App Engine flexible environment using files or zip.
  required final pulumi.Input<CloudBuildOptionsResponseAppengineV1beta>
  cloudBuildOptions,

  /// The Docker image for the container that runs the version. Only applicable for instances running in the App Engine flexible environment.
  required final pulumi.Input<ContainerInfoResponseAppengineV1beta> container,

  /// Manifest of the files stored in Google Cloud Storage that are included as part of this version. All files must be readable using the credentials supplied with this call.
  required final pulumi.Input<Map<String, String>> files,

  /// The zip file for this deployment, if this is a zip deployment.
  required final pulumi.Input<ZipInfoResponseAppengineV1beta> zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'build':
          pulumi.Input.mapInputValue<BuildInfoResponse, Map<String, dynamic>>(
            build,
            (value) => value.toMap(),
          ),
      'cloudBuildOptions':
          pulumi.Input.mapInputValue<
            CloudBuildOptionsResponseAppengineV1beta,
            Map<String, dynamic>
          >(cloudBuildOptions, (value) => value.toMap()),
      'container':
          pulumi.Input.mapInputValue<
            ContainerInfoResponseAppengineV1beta,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'files': files,
      'zip':
          pulumi.Input.mapInputValue<
            ZipInfoResponseAppengineV1beta,
            Map<String, dynamic>
          >(zip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeObjectInput(map['build'], BuildInfoResponse.fromMap),
      cloudBuildOptions: pulumi.decodeObjectInput(
        map['cloudBuildOptions'],
        CloudBuildOptionsResponseAppengineV1beta.fromMap,
      ),
      container: pulumi.decodeObjectInput(
        map['container'],
        ContainerInfoResponseAppengineV1beta.fromMap,
      ),
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zip: pulumi.decodeObjectInput(
        map['zip'],
        ZipInfoResponseAppengineV1beta.fromMap,
      ),
    );
  }
}
