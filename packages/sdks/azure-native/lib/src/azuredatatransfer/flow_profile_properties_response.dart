// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_profile_rulesets_response.dart';

/// Defines the full set of properties for a FlowProfile resource.
class const FlowProfilePropertiesResponse({
  /// A user-defined description of the FlowProfile.
  required final pulumi.Input<String> description,

  /// A guid represented as a string for the FlowProfile resource, assigned by the system.
  required final pulumi.Input<String> flowProfileId,

  /// The current provisioning state of the FlowProfile.
  required final pulumi.Input<String> provisioningState,

  /// The data replication scenario handled by this FlowProfile. Please not, that this value cannot be updated after creation.
  required final pulumi.Input<String> replicationScenario,

  /// A set of configurable rulesets applied to this FlowProfile.
  final pulumi.Input<FlowProfileRulesetsResponse?>? rulesets,

  /// The operational status of the FlowProfile.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'flowProfileId': flowProfileId,
      'provisioningState': provisioningState,
      'replicationScenario': replicationScenario,
      'rulesets':
          ?pulumi.Input.mapOptionalInputValue<
            FlowProfileRulesetsResponse,
            Map<String, dynamic>
          >(rulesets, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      flowProfileId: pulumi.decodeInput(
        map['flowProfileId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicationScenario: pulumi.decodeInput(
        map['replicationScenario'],
        pulumi.decodeString,
      ),
      rulesets: pulumi.decodeOptionalObjectInput(
        map['rulesets'],
        FlowProfileRulesetsResponse.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
