// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_app_version_deployment_cloud_build_options.dart';
import 'flexible_app_version_deployment_container.dart';
import 'flexible_app_version_deployment_file.dart';
import 'flexible_app_version_deployment_zip.dart';

class const FlexibleAppVersionDeployment({
  /// Options for the build operations performed as a part of the version deployment. Only applicable when creating a version using source code directly.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionDeploymentCloudBuildOptions?>?
  cloudBuildOptions,

  /// The Docker image for the container that runs the version.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionDeploymentContainer?>? container,

  /// Manifest of the files stored in Google Cloud Storage that are included as part of this version.
  /// All files must be readable using the credentials supplied with this call.
  /// Structure is documented below.
  final pulumi.Input<List<FlexibleAppVersionDeploymentFile>?>? files,

  /// Zip File
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionDeploymentZip?>? zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudBuildOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionDeploymentCloudBuildOptions,
            Map<String, dynamic>
          >(cloudBuildOptions, (value) => value.toMap()),
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionDeploymentContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'files':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlexibleAppVersionDeploymentFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  FlexibleAppVersionDeploymentFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zip':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionDeploymentZip,
            Map<String, dynamic>
          >(zip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudBuildOptions: pulumi.decodeOptionalObjectInput(
        map['cloudBuildOptions'],
        FlexibleAppVersionDeploymentCloudBuildOptions.fromMap,
      ),
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        FlexibleAppVersionDeploymentContainer.fromMap,
      ),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          FlexibleAppVersionDeploymentFile.fromMap,
        ),
      ),
      zip: pulumi.decodeOptionalObjectInput(
        map['zip'],
        FlexibleAppVersionDeploymentZip.fromMap,
      ),
    );
  }
}
