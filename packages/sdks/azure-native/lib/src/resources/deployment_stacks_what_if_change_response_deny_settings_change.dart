// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deny_settings_response.dart';
import 'deployment_stacks_what_if_property_change_response.dart';

/// Predicted changes to the deployment stack deny settings.
class const DeploymentStacksWhatIfChangeResponseDenySettingsChange({
  /// The predicted value after the deployment is executed.
  final pulumi.Input<DenySettingsResponse?>? after,

  /// The predicted value before the deployment is executed.
  final pulumi.Input<DenySettingsResponse?>? before,

  /// The predicted changes to the properties."
  final pulumi.Input<List<DeploymentStacksWhatIfPropertyChangeResponse>?>?
  delta,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'after':
          ?pulumi.Input.mapOptionalInputValue<
            DenySettingsResponse,
            Map<String, dynamic>
          >(after, (value) => value.toMap()),
      'before':
          ?pulumi.Input.mapOptionalInputValue<
            DenySettingsResponse,
            Map<String, dynamic>
          >(before, (value) => value.toMap()),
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
      after: pulumi.decodeOptionalObjectInput(
        map['after'],
        DenySettingsResponse.fromMap,
      ),
      before: pulumi.decodeOptionalObjectInput(
        map['before'],
        DenySettingsResponse.fromMap,
      ),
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
