// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exempt_priority_level_configuration_patch.dart';
import 'limited_priority_level_configuration_patch.dart';

/// PriorityLevelConfigurationSpec specifies the configuration of a priority level.
class const PriorityLevelConfigurationSpecPatch({
  /// `exempt` specifies how requests are handled for an exempt priority level. This field MUST be empty if `type` is `"Limited"`. This field MAY be non-empty if `type` is `"Exempt"`. If empty and `type` is `"Exempt"` then the default values for `ExemptPriorityLevelConfiguration` apply.
  final pulumi.Input<ExemptPriorityLevelConfigurationPatch?>? exempt,

  /// `limited` specifies how requests are handled for a Limited priority level. This field must be non-empty if and only if `type` is `"Limited"`.
  final pulumi.Input<LimitedPriorityLevelConfigurationPatch?>? limited,

  /// `type` indicates whether this priority level is subject to limitation on request execution.  A value of `"Exempt"` means that requests of this priority level are not subject to a limit (and thus are never queued) and do not detract from the capacity made available to other priority levels.  A value of `"Limited"` means that (a) requests of this priority level _are_ subject to limits and (b) some of the server's limited capacity is made available exclusively to this priority level. Required.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exempt':
          ?pulumi.Input.mapOptionalInputValue<
            ExemptPriorityLevelConfigurationPatch,
            Map<String, dynamic>
          >(exempt, (value) => value.toMap()),
      'limited':
          ?pulumi.Input.mapOptionalInputValue<
            LimitedPriorityLevelConfigurationPatch,
            Map<String, dynamic>
          >(limited, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exempt: pulumi.decodeOptionalObjectInput(
        map['exempt'],
        ExemptPriorityLevelConfigurationPatch.fromMap,
      ),
      limited: pulumi.decodeOptionalObjectInput(
        map['limited'],
        LimitedPriorityLevelConfigurationPatch.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
