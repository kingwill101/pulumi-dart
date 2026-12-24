// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_group_override_action_parameters.dart';

/// Defines the origin group override action for the delivery rule.
class const OriginGroupOverrideAction({
  /// The name of the action for the delivery rule.
  /// Expected value is 'OriginGroupOverride'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the action.
  required final pulumi.Input<OriginGroupOverrideActionParameters> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            OriginGroupOverrideActionParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        OriginGroupOverrideActionParameters.fromMap,
      ),
    );
  }
}
