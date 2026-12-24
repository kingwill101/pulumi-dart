// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnomalyDetectorMissingDataAction({
  /// Whether to treat missing data points as anomalies. Must be set to `true`. Conflicts with `skip`.
  final pulumi.Input<bool?>? markAsAnomaly,

  /// Whether to skip missing data points without reporting them as anomalies. Must be set to `true`. Conflicts with `markAsAnomaly`.
  final pulumi.Input<bool?>? skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'markAsAnomaly': ?markAsAnomaly, 'skip': ?skip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      markAsAnomaly: pulumi.decodeOptionalInput(
        map['markAsAnomaly'],
        pulumi.decodeBool,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeBool),
    );
  }
}
