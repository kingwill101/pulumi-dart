// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_deployment_metadata_component_output_parameter.dart';
import 'application_deployment_metadata_error.dart';

class const ApplicationDeploymentMetadata({
  /// (Output)
  /// The Cloud Build instance UUID associated with the deployment.
  final pulumi.Input<String?>? build,

  /// (Output)
  /// The component output parameters of the deployment.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApplicationDeploymentMetadataComponentOutputParameter>?
  >?
  componentOutputParameters,

  /// (Output)
  /// The error associated with the deployment.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationDeploymentMetadataError>?>? errors,

  /// (Output)
  /// The number of deployment retries attempted.
  final pulumi.Input<int?>? retryAttempts,

  /// (Output)
  /// The revision of the deployment associated with the application.
  final pulumi.Input<String?>? revision,

  /// (Output)
  /// The Cloud Build worker pool used to deploy the application.
  final pulumi.Input<String?>? workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'build': ?build,
      'componentOutputParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDeploymentMetadataComponentOutputParameter>,
            List<Map<String, dynamic>>
          >(
            componentOutputParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDeploymentMetadataComponentOutputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDeploymentMetadataError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDeploymentMetadataError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retryAttempts': ?retryAttempts,
      'revision': ?revision,
      'workerPool': ?workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeOptionalInput(map['build'], pulumi.decodeString),
      componentOutputParameters: pulumi.decodeOptionalInput(
        map['componentOutputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDeploymentMetadataComponentOutputParameter.fromMap,
        ),
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDeploymentMetadataError.fromMap,
        ),
      ),
      retryAttempts: pulumi.decodeOptionalInput(
        map['retryAttempts'],
        pulumi.decodeInt,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      workerPool: pulumi.decodeOptionalInput(
        map['workerPool'],
        pulumi.decodeString,
      ),
    );
  }
}
