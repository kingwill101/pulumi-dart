// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_properties_specification_response.dart';
import 'custom_rollout_properties_status_response.dart';

class const CustomRolloutPropertiesResponse({
  /// The provisioned state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The specification.
  required final pulumi.Input<CustomRolloutPropertiesSpecificationResponse>
  specification,

  /// The status.
  final pulumi.Input<CustomRolloutPropertiesStatusResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'specification':
          pulumi.Input.mapInputValue<
            CustomRolloutPropertiesSpecificationResponse,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutPropertiesStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      specification: pulumi.decodeObjectInput(
        map['specification'],
        CustomRolloutPropertiesSpecificationResponse.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        CustomRolloutPropertiesStatusResponse.fromMap,
      ),
    );
  }
}
