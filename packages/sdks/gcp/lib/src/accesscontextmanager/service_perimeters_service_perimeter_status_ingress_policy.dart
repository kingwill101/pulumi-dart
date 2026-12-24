// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_ingress_policy_ingress_from.dart';
import 'service_perimeters_service_perimeter_status_ingress_policy_ingress_to.dart';

class const ServicePerimetersServicePerimeterStatusIngressPolicy({
  /// Defines the conditions on the source of a request causing this `IngressPolicy`
  /// to apply.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusIngressPolicyIngressFrom?
  >?
  ingressFrom,

  /// Defines the conditions on the `ApiOperation` and request destination that cause
  /// this `IngressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusIngressPolicyIngressTo?
  >?
  ingressTo,

  /// Human readable title. Must be unique within the perimeter. Does not affect behavior.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingressFrom':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusIngressPolicyIngressFrom,
            Map<String, dynamic>
          >(ingressFrom, (value) => value.toMap()),
      'ingressTo':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusIngressPolicyIngressTo,
            Map<String, dynamic>
          >(ingressTo, (value) => value.toMap()),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressFrom: pulumi.decodeOptionalObjectInput(
        map['ingressFrom'],
        ServicePerimetersServicePerimeterStatusIngressPolicyIngressFrom.fromMap,
      ),
      ingressTo: pulumi.decodeOptionalObjectInput(
        map['ingressTo'],
        ServicePerimetersServicePerimeterStatusIngressPolicyIngressTo.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
