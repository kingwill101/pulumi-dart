// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvm_checkpoints_checkpoint.dart';
import 'get_microvm_checkpoints_filter.dart';
import 'get_microvm_checkpoints_sort.dart';

/// Result data returned by getMicrovmCheckpoints.
class const GetMicrovmCheckpointsResult({
  /// A list of checkpoints satisfying any `filter` and `sort` criteria. Each checkpoint has the following attributes:
  final List<GetMicrovmCheckpointsCheckpoint>? checkpoints,
  final List<GetMicrovmCheckpointsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  final String? microvmId,
  final List<GetMicrovmCheckpointsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkpoints': ?switch (checkpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMicrovmCheckpointsCheckpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMicrovmCheckpointsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'microvmId': ?microvmId,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMicrovmCheckpointsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpoints: pulumi.decodeOptional(
        map['checkpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMicrovmCheckpointsCheckpoint.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmCheckpointsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      microvmId: pulumi.decodeOptional(map['microvmId'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmCheckpointsSort.fromMap),
      ),
    );
  }
}
