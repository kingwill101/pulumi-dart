// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_placement_target.dart';

class const WorkersScriptPlacement({
  /// Not supported: setting it fails validation. Use mode='targeted' and target = [{ host = "db.example.com:5432" }] instead.
  final pulumi.Input<String?>? host,

  /// Not supported: setting it fails validation. Use mode='targeted' and target = [{ hostname = "api.example.com" }] instead.
  final pulumi.Input<String?>? hostname,

  /// The last time the script was analyzed for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  final pulumi.Input<String?>? lastAnalyzedAt,

  /// Placement mode. "smart" enables [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). "targeted" runs the Worker near the one entry in target, which is required.
  /// Available values: "smart", "targeted".
  final pulumi.Input<String?>? mode,

  /// Not supported: setting it fails validation. Use mode='targeted' and target = [{ region = "aws:us-east-1" }] instead.
  final pulumi.Input<String?>? region,

  /// Status of [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  /// Available values: "SUCCESS", "UNSUPPORTED*APPLICATION", "INSUFFICIENT*INVOCATIONS".
  final pulumi.Input<String?>? status,

  /// Array of placement targets (currently limited to single target). Requires mode='targeted'.
  final pulumi.Input<List<WorkersScriptPlacementTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'hostname': ?hostname,
      'lastAnalyzedAt': ?lastAnalyzedAt,
      'mode': ?mode,
      'region': ?region,
      'status': ?status,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkersScriptPlacementTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  WorkersScriptPlacementTarget,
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
      lastAnalyzedAt: pulumi.decodeOptionalInput(
        map['lastAnalyzedAt'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkersScriptPlacementTarget.fromMap,
        ),
      ),
    );
  }
}
