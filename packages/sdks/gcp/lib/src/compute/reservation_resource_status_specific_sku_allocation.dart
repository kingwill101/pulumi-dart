// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationResourceStatusSpecificSkuAllocation({
  /// (Output)
  /// ID of the instance template used to populate reservation properties.
  final pulumi.Input<String?>? sourceInstanceTemplateId,

  /// (Output)
  /// Per service utilization breakdown. The Key is the Google Cloud managed service name.
  final pulumi.Input<Map<String, String>?>? utilizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceInstanceTemplateId': ?sourceInstanceTemplateId,
      'utilizations': ?utilizations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceInstanceTemplateId: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplateId'],
        pulumi.decodeString,
      ),
      utilizations: pulumi.decodeOptionalInput(
        map['utilizations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
