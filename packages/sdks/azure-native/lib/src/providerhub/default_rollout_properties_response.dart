// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_properties_specification_response.dart';
import 'default_rollout_properties_status_response.dart';

class const DefaultRolloutPropertiesResponse({
  /// The provisioned state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The default rollout specification.
  final pulumi.Input<DefaultRolloutPropertiesSpecificationResponse?>?
  specification,

  /// The default rollout status.
  final pulumi.Input<DefaultRolloutPropertiesStatusResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'specification':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutPropertiesSpecificationResponse,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutPropertiesStatusResponse,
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
      specification: pulumi.decodeOptionalObjectInput(
        map['specification'],
        DefaultRolloutPropertiesSpecificationResponse.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        DefaultRolloutPropertiesStatusResponse.fromMap,
      ),
    );
  }
}
