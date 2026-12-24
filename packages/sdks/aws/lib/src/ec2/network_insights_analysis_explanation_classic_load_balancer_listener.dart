// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAnalysisExplanationClassicLoadBalancerListener({
  final pulumi.Input<int?>? instancePort,
  final pulumi.Input<int?>? loadBalancerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': ?instancePort,
      'loadBalancerPort': ?loadBalancerPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePort: pulumi.decodeOptionalInput(
        map['instancePort'],
        pulumi.decodeInt,
      ),
      loadBalancerPort: pulumi.decodeOptionalInput(
        map['loadBalancerPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
