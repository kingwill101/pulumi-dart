// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policysimulator_v1_get_replay_args_doc}
/// Arguments for getReplay.
/// {@endtemplate}
/// {@macro pulumi_policysimulator_v1_get_replay_args_doc}
class const GetReplayArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> replayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'replayId': replayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      replayId: pulumi.decodeInput(map['replayId'], pulumi.decodeString),
    );
  }
}
