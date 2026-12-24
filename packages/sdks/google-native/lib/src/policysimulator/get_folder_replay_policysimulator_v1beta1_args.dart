// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policysimulator_v1beta1_get_folder_replay_policysimulator_v1beta1_args_doc}
/// Arguments for getFolderReplay.
/// {@endtemplate}
/// {@macro pulumi_policysimulator_v1beta1_get_folder_replay_policysimulator_v1beta1_args_doc}
class const GetFolderReplayPolicysimulatorV1beta1Args({
  required final pulumi.Input<String> folderId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> replayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderId': folderId,
      'location': location,
      'replayId': replayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      replayId: pulumi.decodeInput(map['replayId'], pulumi.decodeString),
    );
  }
}
