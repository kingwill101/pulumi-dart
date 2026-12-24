// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata_cloud_control_details.dart';

class const FrameworkDeploymentCloudControlMetadata({
  /// CloudControlDetails contains the details of a CloudControl.
  /// Structure is documented below.
  required final pulumi.Input<
    FrameworkDeploymentCloudControlMetadataCloudControlDetails
  >
  cloudControlDetails,

  /// Enforcement mode for the framework deployment.
  /// Possible values:
  /// PREVENTIVE
  /// DETECTIVE
  /// AUDIT
  required final pulumi.Input<String> enforcementMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudControlDetails':
          pulumi.Input.mapInputValue<
            FrameworkDeploymentCloudControlMetadataCloudControlDetails,
            Map<String, dynamic>
          >(cloudControlDetails, (value) => value.toMap()),
      'enforcementMode': enforcementMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudControlDetails: pulumi.decodeObjectInput(
        map['cloudControlDetails'],
        FrameworkDeploymentCloudControlMetadataCloudControlDetails.fromMap,
      ),
      enforcementMode: pulumi.decodeInput(
        map['enforcementMode'],
        pulumi.decodeString,
      ),
    );
  }
}
