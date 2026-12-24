// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_stacks_what_if_property_change_response.dart';

/// The predicted changes to the resource configuration.
class const DeploymentStacksWhatIfResourceChangeResponseResourceConfigurationChanges({
  /// The predicted value after the deployment is executed.
  final pulumi.Input<dynamic>? after,

  /// The predicted value before the deployment is executed.
  final pulumi.Input<dynamic>? before,

  /// The predicted changes to the properties."
  final pulumi.Input<List<DeploymentStacksWhatIfPropertyChangeResponse>?>?
  delta,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'after': ?after,
      'before': ?before,
      'delta':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentStacksWhatIfPropertyChangeResponse>,
            List<Map<String, dynamic>>
          >(
            delta,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentStacksWhatIfPropertyChangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      after: pulumi.decodeOptionalInput(map['after'], (value) => value),
      before: pulumi.decodeOptionalInput(map['before'], (value) => value),
      delta: pulumi.decodeOptionalInput(
        map['delta'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentStacksWhatIfPropertyChangeResponse.fromMap,
        ),
      ),
    );
  }
}
