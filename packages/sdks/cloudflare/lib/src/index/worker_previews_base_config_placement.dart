// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_previews_base_config_placement_target.dart';

class const WorkerPreviewsBaseConfigPlacement({
  /// TCP host and port for targeted placement.
  final pulumi.Input<String?>? host,

  /// HTTP hostname for targeted placement.
  final pulumi.Input<String?>? hostname,

  /// Enables [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  final pulumi.Input<String?>? mode,

  /// Cloud region for targeted placement in format 'provider:region'.
  final pulumi.Input<String?>? region,

  /// Array of placement targets (currently limited to single target).
  final pulumi.Input<List<WorkerPreviewsBaseConfigPlacementTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'hostname': ?hostname,
      'mode': ?mode,
      'region': ?region,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerPreviewsBaseConfigPlacementTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerPreviewsBaseConfigPlacementTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerPreviewsBaseConfigPlacementTarget.fromMap,
        ),
      ),
    );
  }
}
