// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_properties_specification.dart';
import 'custom_rollout_properties_status.dart';

class const CustomRolloutProperties({
  /// The specification.
  required final pulumi.Input<CustomRolloutPropertiesSpecification>
  specification,

  /// The status.
  final pulumi.Input<CustomRolloutPropertiesStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification':
          pulumi.Input.mapInputValue<
            CustomRolloutPropertiesSpecification,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutPropertiesStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeObjectInput(
        map['specification'],
        CustomRolloutPropertiesSpecification.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        CustomRolloutPropertiesStatus.fromMap,
      ),
    );
  }
}
