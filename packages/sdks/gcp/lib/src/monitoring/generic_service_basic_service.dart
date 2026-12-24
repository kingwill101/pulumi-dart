// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GenericServiceBasicService({
  /// Labels that specify the resource that emits the monitoring data
  /// which is used for SLO reporting of this `Service`.
  final pulumi.Input<Map<String, String>?>? serviceLabels,

  /// The type of service that this basic service defines, e.g.
  /// APP_ENGINE service type
  final pulumi.Input<String?>? serviceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceLabels': ?serviceLabels,
      'serviceType': ?serviceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceLabels: pulumi.decodeOptionalInput(
        map['serviceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
    );
  }
}
