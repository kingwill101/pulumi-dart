// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_recovery_control_control_panel_control_panel_args_doc}
/// The set of arguments for ControlPanel.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_control_control_panel_control_panel_args_doc}
class const ControlPanelArgs({
  /// ARN of the cluster in which this control panel will reside.
  required final pulumi.Input<String> clusterArn,

  /// Name describing the control panel.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
