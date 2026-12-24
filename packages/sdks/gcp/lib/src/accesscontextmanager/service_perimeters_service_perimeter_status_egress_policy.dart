// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_egress_policy_egress_from.dart';
import 'service_perimeters_service_perimeter_status_egress_policy_egress_to.dart';

class const ServicePerimetersServicePerimeterStatusEgressPolicy({
  /// Defines conditions on the source of a request causing this `EgressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusEgressPolicyEgressFrom?
  >?
  egressFrom,

  /// Defines the conditions on the `ApiOperation` and destination resources that
  /// cause this `EgressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusEgressPolicyEgressTo?
  >?
  egressTo,

  /// Human readable title. Must be unique within the perimeter. Does not affect behavior.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressFrom':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusEgressPolicyEgressFrom,
            Map<String, dynamic>
          >(egressFrom, (value) => value.toMap()),
      'egressTo':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusEgressPolicyEgressTo,
            Map<String, dynamic>
          >(egressTo, (value) => value.toMap()),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressFrom: pulumi.decodeOptionalObjectInput(
        map['egressFrom'],
        ServicePerimetersServicePerimeterStatusEgressPolicyEgressFrom.fromMap,
      ),
      egressTo: pulumi.decodeOptionalObjectInput(
        map['egressTo'],
        ServicePerimetersServicePerimeterStatusEgressPolicyEgressTo.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
