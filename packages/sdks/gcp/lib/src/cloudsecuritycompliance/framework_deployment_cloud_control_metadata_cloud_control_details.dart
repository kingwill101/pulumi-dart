// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata_cloud_control_details_parameter.dart';

class const FrameworkDeploymentCloudControlMetadataCloudControlDetails({
  /// Major revision of cloudcontrol
  required final pulumi.Input<String> majorRevisionId,

  /// The name of the CloudControl in the format:
  /// "{parent}/locations/{location}/cloudControls/{cloud-control}"
  required final pulumi.Input<String> name,

  /// Parameters is a key-value pair that is required by the CloudControl. The
  /// specification of these parameters will be present in cloudcontrol.Eg: {
  /// "name": "location","value": "us-west-1"}.
  /// Structure is documented below.
  final pulumi.Input<
    List<FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameter>?
  >?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'majorRevisionId': majorRevisionId,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      majorRevisionId: pulumi.decodeInput(
        map['majorRevisionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameter
              .fromMap,
        ),
      ),
    );
  }
}
