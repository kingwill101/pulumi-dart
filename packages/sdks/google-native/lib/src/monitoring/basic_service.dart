// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A well-known service type, defined by its service type and service labels. Documentation and examples here (https://cloud.google.com/stackdriver/docs/solutions/slo-monitoring/api/api-structures#basic-svc-w-basic-sli).
class const BasicService({
  /// Labels that specify the resource that emits the monitoring data which is used for SLO reporting of this Service. Documentation and valid values for given service types here (https://cloud.google.com/stackdriver/docs/solutions/slo-monitoring/api/api-structures#basic-svc-w-basic-sli).
  final pulumi.Input<Map<String, String>?>? serviceLabels,

  /// The type of service that this basic service defines, e.g. APP_ENGINE service type. Documentation and valid values here (https://cloud.google.com/stackdriver/docs/solutions/slo-monitoring/api/api-structures#basic-svc-w-basic-sli).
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
