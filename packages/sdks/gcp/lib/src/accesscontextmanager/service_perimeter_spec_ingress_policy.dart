// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_spec_ingress_policy_ingress_from.dart';
import 'service_perimeter_spec_ingress_policy_ingress_to.dart';

class const ServicePerimeterSpecIngressPolicy({
  /// Defines the conditions on the source of a request causing this `IngressPolicy`
  /// to apply.
  /// Structure is documented below.
  final pulumi.Input<ServicePerimeterSpecIngressPolicyIngressFrom?>?
  ingressFrom,

  /// Defines the conditions on the `ApiOperation` and request destination that cause
  /// this `IngressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<ServicePerimeterSpecIngressPolicyIngressTo?>? ingressTo,

  /// Human readable title. Must be unique within the perimeter. Does not affect behavior.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingressFrom':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimeterSpecIngressPolicyIngressFrom,
            Map<String, dynamic>
          >(ingressFrom, (value) => value.toMap()),
      'ingressTo':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimeterSpecIngressPolicyIngressTo,
            Map<String, dynamic>
          >(ingressTo, (value) => value.toMap()),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressFrom: pulumi.decodeOptionalObjectInput(
        map['ingressFrom'],
        ServicePerimeterSpecIngressPolicyIngressFrom.fromMap,
      ),
      ingressTo: pulumi.decodeOptionalObjectInput(
        map['ingressTo'],
        ServicePerimeterSpecIngressPolicyIngressTo.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
