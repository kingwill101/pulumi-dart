// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeCoolAccess({
  /// The coolness period in days for the volume. Possible vales are between `2` and `183`.
  required final pulumi.Input<int> coolnessPeriodInDays,

  /// The cool access retrieval policy for the volume. Possible values are `Default`, `Never` and `OnRead`.
  required final pulumi.Input<String> retrievalPolicy,

  /// The cool access tiering policy for the volume. Possible values are `Auto` and `SnapshotOnly`.
  required final pulumi.Input<String> tieringPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolnessPeriodInDays': coolnessPeriodInDays,
      'retrievalPolicy': retrievalPolicy,
      'tieringPolicy': tieringPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolnessPeriodInDays: pulumi.decodeInput(
        map['coolnessPeriodInDays'],
        pulumi.decodeInt,
      ),
      retrievalPolicy: pulumi.decodeInput(
        map['retrievalPolicy'],
        pulumi.decodeString,
      ),
      tieringPolicy: pulumi.decodeInput(
        map['tieringPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
