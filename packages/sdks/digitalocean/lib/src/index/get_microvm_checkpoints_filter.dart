// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmCheckpointsFilter({
  /// Set to `true` to require that a field match all of the
  /// `values` instead of just one or more of them.
  final pulumi.Input<bool?>? all,

  /// Filter the checkpoints by this key. This may be one of
  /// `id`, `name`, `microvmId`, `microvmName`, `ociRef`, `region`, `status`,
  /// `memoryBytes`, `diskBytes`, `createdAt`, or `failureReason`.
  required final pulumi.Input<String> key,

  /// One of `exact` (default), `re`, or `substring`.
  final pulumi.Input<String?>? matchBy,

  /// A list of values to match against the `key` field.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'key': key,
      'matchBy': ?matchBy,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      matchBy: pulumi.decodeOptionalInput(map['matchBy'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
