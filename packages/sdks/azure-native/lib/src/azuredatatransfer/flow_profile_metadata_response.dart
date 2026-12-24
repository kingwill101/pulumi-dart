// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The FlowProfile Metadata used to concisely provide all publicly viewable information.
class const FlowProfileMetadataResponse({
  /// A description of the FlowProfile and its rulesets. The description should describe the flowprofile's purpose and rulesets applied.
  required final pulumi.Input<String> description,

  /// A guid represented as a string for the FlowProfile resource, assigned by the system.
  required final pulumi.Input<String> flowProfileId,

  /// The name of the FlowProfile.
  required final pulumi.Input<String> name,

  /// The name of the parent Pipeline Azure resource associated with this FlowProfile.
  required final pulumi.Input<String> pipeline,

  /// The data replication scenario handled by this FlowProfile. Please note, that this value cannot be updated after creation. See the FlowProfilePatchProperties to see updateable properties.
  required final pulumi.Input<String> replicationScenario,

  /// The operational status of the FlowProfile.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'flowProfileId': flowProfileId,
      'name': name,
      'pipeline': pipeline,
      'replicationScenario': replicationScenario,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pipeline: pulumi.decodeInput(map['pipeline'], pulumi.decodeString),
      replicationScenario: pulumi.decodeInput(
        map['replicationScenario'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
