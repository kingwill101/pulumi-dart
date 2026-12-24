// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigGceClusterConfigReservationAffinity({
  /// Type of reservation to consume Possible values: TYPE_UNSPECIFIED, NO_RESERVATION, ANY_RESERVATION, SPECIFIC_RESERVATION
  final pulumi.Input<String?>? consumeReservationType,

  /// Corresponds to the label key of reservation resource.
  final pulumi.Input<String?>? key,

  /// Corresponds to the label values of reservation resource.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumeReservationType': ?consumeReservationType,
      'key': ?key,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumeReservationType: pulumi.decodeOptionalInput(
        map['consumeReservationType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
