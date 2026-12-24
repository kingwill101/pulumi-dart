// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_component_parameter_parameter.dart';

class const ApplicationComponentParameter({
  /// The URI of the component that the parameters belong to.
  required final pulumi.Input<String> component,

  /// A list of parameters associated with the component.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationComponentParameterParameter>?>? parameters,

  /// (Output)
  /// The deployment state of the component.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': component,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationComponentParameterParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationComponentParameterParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeInput(map['component'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationComponentParameterParameter.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
