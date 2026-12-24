// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_scripts_result_placement_target.dart';

class const GetWorkersScriptsResultPlacement({
  /// TCP host and port for targeted placement.
  required final pulumi.Input<String> host,

  /// HTTP hostname for targeted placement.
  required final pulumi.Input<String> hostname,

  /// The last time the script was analyzed for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  required final pulumi.Input<String> lastAnalyzedAt,

  /// Enables [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  required final pulumi.Input<String> mode,

  /// Cloud region for targeted placement in format 'provider:region'.
  required final pulumi.Input<String> region,

  /// Status of [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  /// Available values: "SUCCESS", "UNSUPPORTED_APPLICATION", "INSUFFICIENT_INVOCATIONS".
  required final pulumi.Input<String> status,

  /// Array of placement targets (currently limited to single target).
  required final pulumi.Input<List<GetWorkersScriptsResultPlacementTarget>>
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'hostname': hostname,
      'lastAnalyzedAt': lastAnalyzedAt,
      'mode': mode,
      'region': region,
      'status': status,
      'targets':
          pulumi.Input.mapInputValue<
            List<GetWorkersScriptsResultPlacementTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersScriptsResultPlacementTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      lastAnalyzedAt: pulumi.decodeInput(
        map['lastAnalyzedAt'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersScriptsResultPlacementTarget.fromMap,
        ),
      ),
    );
  }
}
