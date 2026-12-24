// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_scale_settings_response.dart';
import 'fixed_scale_settings_response.dart';

/// Defines the desired size of the pool. This can either be 'fixedScale' where the requested targetDedicatedNodes is specified, or 'autoScale' which defines a formula which is periodically reevaluated. If this property is not specified, the pool will have a fixed scale with 0 targetDedicatedNodes.
class const ScaleSettingsResponse({
  /// This property and fixedScale are mutually exclusive and one of the properties must be specified.
  final pulumi.Input<AutoScaleSettingsResponse?>? autoScale,

  /// This property and autoScale are mutually exclusive and one of the properties must be specified.
  final pulumi.Input<FixedScaleSettingsResponse?>? fixedScale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScale':
          ?pulumi.Input.mapOptionalInputValue<
            AutoScaleSettingsResponse,
            Map<String, dynamic>
          >(autoScale, (value) => value.toMap()),
      'fixedScale':
          ?pulumi.Input.mapOptionalInputValue<
            FixedScaleSettingsResponse,
            Map<String, dynamic>
          >(fixedScale, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScale: pulumi.decodeOptionalObjectInput(
        map['autoScale'],
        AutoScaleSettingsResponse.fromMap,
      ),
      fixedScale: pulumi.decodeOptionalObjectInput(
        map['fixedScale'],
        FixedScaleSettingsResponse.fromMap,
      ),
    );
  }
}
