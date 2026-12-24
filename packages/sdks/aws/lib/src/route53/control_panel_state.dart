// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ControlPanel resources.
class const ControlPanelState({
  /// ARN of the control panel.
  final pulumi.Input<String?>? arn,

  /// ARN of the cluster in which this control panel will reside.
  final pulumi.Input<String?>? clusterArn,

  /// Whether a control panel is default.
  final pulumi.Input<bool?>? defaultControlPanel,

  /// Name describing the control panel.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Number routing controls in a control panel.
  final pulumi.Input<int?>? routingControlCount,

  /// Status of control panel: `PENDING` when it is being created/updated, `PENDING_DELETION` when it is being deleted, and `DEPLOYED` otherwise.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterArn': ?clusterArn,
      'defaultControlPanel': ?defaultControlPanel,
      'name': ?name,
      'routingControlCount': ?routingControlCount,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      defaultControlPanel: pulumi.decodeOptionalInput(
        map['defaultControlPanel'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingControlCount: pulumi.decodeOptionalInput(
        map['routingControlCount'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
