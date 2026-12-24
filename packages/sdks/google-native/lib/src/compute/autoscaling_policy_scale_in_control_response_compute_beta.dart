// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fixed_or_percent_response_compute_beta.dart';

/// Configuration that allows for slower scale in so that even if Autoscaler recommends an abrupt scale in of a MIG, it will be throttled as specified by the parameters below.
class const AutoscalingPolicyScaleInControlResponseComputeBeta({
  /// Maximum allowed number (or %) of VMs that can be deducted from the peak recommendation during the window autoscaler looks at when computing recommendations. Possibly all these VMs can be deleted at once so user service needs to be prepared to lose that many VMs in one step.
  required final pulumi.Input<FixedOrPercentResponseComputeBeta>
  maxScaledInReplicas,

  /// How far back autoscaling looks when computing recommendations to include directives regarding slower scale in, as described above.
  required final pulumi.Input<int> timeWindowSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxScaledInReplicas':
          pulumi.Input.mapInputValue<
            FixedOrPercentResponseComputeBeta,
            Map<String, dynamic>
          >(maxScaledInReplicas, (value) => value.toMap()),
      'timeWindowSec': timeWindowSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxScaledInReplicas: pulumi.decodeObjectInput(
        map['maxScaledInReplicas'],
        FixedOrPercentResponseComputeBeta.fromMap,
      ),
      timeWindowSec: pulumi.decodeInput(map['timeWindowSec'], pulumi.decodeInt),
    );
  }
}
