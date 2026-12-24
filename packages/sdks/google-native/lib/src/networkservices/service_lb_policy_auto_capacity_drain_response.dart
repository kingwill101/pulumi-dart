// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to specify if an unhealthy IG/NEG should be considered for global load balancing and traffic routing.
class const ServiceLbPolicyAutoCapacityDrainResponse({
  /// Optional. If set to 'True', an unhealthy IG/NEG will be set as drained. - An IG/NEG is considered unhealthy if less than 25% of the instances/endpoints in the IG/NEG are healthy. - This option will never result in draining more than 50% of the configured IGs/NEGs for the Backend Service.
  required final pulumi.Input<bool> enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool));
  }
}
