// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for controlling consumption metering.
class const ConsumptionMeteringConfigResponseContainerV1beta1({
  /// Whether to enable consumption metering for this cluster. If enabled, a second BigQuery table will be created to hold resource consumption records.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
