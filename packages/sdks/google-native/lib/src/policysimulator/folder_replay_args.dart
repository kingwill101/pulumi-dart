// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_policysimulator_v1_replay_config.dart';

/// {@template pulumi_policysimulator_v1_folder_replay_args_doc}
/// The set of arguments for FolderReplay.
/// {@endtemplate}
/// {@macro pulumi_policysimulator_v1_folder_replay_args_doc}
class const FolderReplayArgs({
  /// The configuration used for the `Replay`.
  required final pulumi.Input<GoogleCloudPolicysimulatorV1ReplayConfig> config,
  required final pulumi.Input<String> folderId,
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GoogleCloudPolicysimulatorV1ReplayConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'folderId': folderId,
      'location': ?location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GoogleCloudPolicysimulatorV1ReplayConfig.fromMap,
      ),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
