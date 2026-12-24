// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_status_egress_policy_egress_from.dart';
import 'service_perimeter_status_egress_policy_egress_to.dart';

class const ServicePerimeterStatusEgressPolicy({
  /// Defines conditions on the source of a request causing this `EgressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<ServicePerimeterStatusEgressPolicyEgressFrom?>? egressFrom,

  /// Defines the conditions on the `ApiOperation` and destination resources that
  /// cause this `EgressPolicy` to apply.
  /// Structure is documented below.
  final pulumi.Input<ServicePerimeterStatusEgressPolicyEgressTo?>? egressTo,

  /// Human readable title. Must be unique within the perimeter. Does not affect behavior.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressFrom':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimeterStatusEgressPolicyEgressFrom,
            Map<String, dynamic>
          >(egressFrom, (value) => value.toMap()),
      'egressTo':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimeterStatusEgressPolicyEgressTo,
            Map<String, dynamic>
          >(egressTo, (value) => value.toMap()),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressFrom: pulumi.decodeOptionalObjectInput(
        map['egressFrom'],
        ServicePerimeterStatusEgressPolicyEgressFrom.fromMap,
      ),
      egressTo: pulumi.decodeOptionalObjectInput(
        map['egressTo'],
        ServicePerimeterStatusEgressPolicyEgressTo.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
