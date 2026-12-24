// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_profile_rulesets.dart';

/// Defines the full set of properties for a FlowProfile resource.
class const FlowProfileProperties({
  /// A user-defined description of the FlowProfile.
  required final pulumi.Input<String> description,

  /// The data replication scenario handled by this FlowProfile. Please not, that this value cannot be updated after creation.
  required final pulumi.Input<dynamic> replicationScenario,

  /// A set of configurable rulesets applied to this FlowProfile.
  final pulumi.Input<FlowProfileRulesets?>? rulesets,

  /// The operational status of the FlowProfile.
  required final pulumi.Input<dynamic> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'replicationScenario': replicationScenario,
      'rulesets':
          ?pulumi.Input.mapOptionalInputValue<
            FlowProfileRulesets,
            Map<String, dynamic>
          >(rulesets, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      replicationScenario: pulumi.decodeInput(
        map['replicationScenario'],
        (value) => value,
      ),
      rulesets: pulumi.decodeOptionalObjectInput(
        map['rulesets'],
        FlowProfileRulesets.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], (value) => value),
    );
  }
}
