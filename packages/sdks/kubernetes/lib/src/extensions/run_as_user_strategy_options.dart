// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idrange.dart';

/// RunAsUserStrategyOptions defines the strategy type and any options used to create the strategy. Deprecated: use RunAsUserStrategyOptions from policy API Group instead.
class const RunAsUserStrategyOptions({
  /// ranges are the allowed ranges of uids that may be used. If you would like to force a single uid then supply a single range with the same start and end. Required for MustRunAs.
  final pulumi.Input<List<IDRange>?>? ranges,

  /// rule is the strategy that will dictate the allowable RunAsUser values that may be set.
  required final pulumi.Input<String> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ranges':
          ?pulumi.Input.mapOptionalInputValue<
            List<IDRange>,
            List<Map<String, dynamic>>
          >(
            ranges,
            (value) => pulumi.Input.encodeList<IDRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'rule': rule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ranges: pulumi.decodeOptionalInput(
        map['ranges'],
        (value) => pulumi.decodeObjectList(value, IDRange.fromMap),
      ),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
    );
  }
}
