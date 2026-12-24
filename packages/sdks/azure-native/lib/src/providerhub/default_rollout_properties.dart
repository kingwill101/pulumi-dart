// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_properties_specification.dart';
import 'default_rollout_properties_status.dart';

class const DefaultRolloutProperties({
  /// The default rollout specification.
  final pulumi.Input<DefaultRolloutPropertiesSpecification?>? specification,

  /// The default rollout status.
  final pulumi.Input<DefaultRolloutPropertiesStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutPropertiesSpecification,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutPropertiesStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeOptionalObjectInput(
        map['specification'],
        DefaultRolloutPropertiesSpecification.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        DefaultRolloutPropertiesStatus.fromMap,
      ),
    );
  }
}
