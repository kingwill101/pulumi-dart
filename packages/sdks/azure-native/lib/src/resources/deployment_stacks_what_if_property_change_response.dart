// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The predicted change to the resource property.
class const DeploymentStacksWhatIfPropertyChangeResponse({
  /// The predicted value after the deployment is executed.
  final pulumi.Input<dynamic>? after,

  /// The predicted value before the deployment is executed.
  final pulumi.Input<dynamic>? before,

  /// Type of change that will be made to the resource when the deployment is executed.
  required final pulumi.Input<String> changeType,

  /// Nested property changes.
  final pulumi.Input<List<DeploymentStacksWhatIfPropertyChangeResponse>?>?
  children,

  /// Type of change that will be made to the resource when the deployment is executed.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'after': ?after,
      'before': ?before,
      'changeType': changeType,
      'children':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentStacksWhatIfPropertyChangeResponse>,
            List<Map<String, dynamic>>
          >(
            children,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentStacksWhatIfPropertyChangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      after: pulumi.decodeOptionalInput(map['after'], (value) => value),
      before: pulumi.decodeOptionalInput(map['before'], (value) => value),
      changeType: pulumi.decodeInput(map['changeType'], pulumi.decodeString),
      children: pulumi.decodeOptionalInput(
        map['children'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentStacksWhatIfPropertyChangeResponse.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
