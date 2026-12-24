// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInsightsAnalysisExplanationClassicLoadBalancerListener({
  required final pulumi.Input<int> instancePort,
  required final pulumi.Input<int> loadBalancerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': instancePort,
      'loadBalancerPort': loadBalancerPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePort: pulumi.decodeInput(map['instancePort'], pulumi.decodeInt),
      loadBalancerPort: pulumi.decodeInput(
        map['loadBalancerPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
