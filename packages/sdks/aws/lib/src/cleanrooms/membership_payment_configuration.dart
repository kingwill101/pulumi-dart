// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_payment_configuration_query_compute.dart';

class const MembershipPaymentConfiguration({
  required final pulumi.Input<MembershipPaymentConfigurationQueryCompute>
  queryCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryCompute':
          pulumi.Input.mapInputValue<
            MembershipPaymentConfigurationQueryCompute,
            Map<String, dynamic>
          >(queryCompute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryCompute: pulumi.decodeObjectInput(
        map['queryCompute'],
        MembershipPaymentConfigurationQueryCompute.fromMap,
      ),
    );
  }
}
