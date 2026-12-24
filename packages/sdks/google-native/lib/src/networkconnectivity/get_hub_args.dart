// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1_get_hub_args_doc}
/// Arguments for getHub.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_get_hub_args_doc}
class const GetHubArgs({
  required final pulumi.Input<String> hubId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hubId': hubId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubId: pulumi.decodeInput(map['hubId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
