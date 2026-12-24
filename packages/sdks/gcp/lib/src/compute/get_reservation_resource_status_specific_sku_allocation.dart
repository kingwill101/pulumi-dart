// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationResourceStatusSpecificSkuAllocation({
  /// ID of the instance template used to populate reservation properties.
  required final pulumi.Input<String> sourceInstanceTemplateId,

  /// Per service utilization breakdown. The Key is the Google Cloud managed service name.
  required final pulumi.Input<Map<String, String>> utilizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceInstanceTemplateId': sourceInstanceTemplateId,
      'utilizations': utilizations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceInstanceTemplateId: pulumi.decodeInput(
        map['sourceInstanceTemplateId'],
        pulumi.decodeString,
      ),
      utilizations: pulumi.decodeInput(
        map['utilizations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
