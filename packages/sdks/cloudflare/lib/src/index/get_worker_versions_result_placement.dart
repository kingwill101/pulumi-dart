// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_placement_target.dart';

class const GetWorkerVersionsResultPlacement({
  /// TCP host and port for targeted placement.
  required final pulumi.Input<String> host,

  /// HTTP hostname for targeted placement.
  required final pulumi.Input<String> hostname,

  /// Enables [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement).
  /// Available values: "smart", "targeted".
  required final pulumi.Input<String> mode,

  /// Cloud region for targeted placement in format 'provider:region'.
  required final pulumi.Input<String> region,

  /// Array of placement targets (currently limited to single target).
  required final pulumi.Input<List<GetWorkerVersionsResultPlacementTarget>>
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'hostname': hostname,
      'mode': mode,
      'region': region,
      'targets':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultPlacementTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultPlacementTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultPlacementTarget.fromMap,
        ),
      ),
    );
  }
}
