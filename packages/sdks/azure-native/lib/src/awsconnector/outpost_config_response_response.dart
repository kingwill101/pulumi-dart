// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_plane_placement_response_response.dart';

/// Definition of OutpostConfigResponse
class const OutpostConfigResponseResponse({
  /// &lt;p&gt;The Amazon EC2 instance type used for the control plane. The instance type is the same for all control plane instances.&lt;/p&gt;
  final pulumi.Input<String?>? controlPlaneInstanceType,

  /// &lt;p&gt;An object representing the placement configuration for all the control plane instances of your local Amazon EKS cluster on an Amazon Web Services Outpost. For more information, see &lt;a href='https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html'&gt;Capacity considerations&lt;/a&gt; in the &lt;i&gt;Amazon EKS User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<ControlPlanePlacementResponseResponse?>?
  controlPlanePlacement,

  /// &lt;p&gt;The ARN of the Outpost that you specified for use with your local Amazon EKS cluster on Outposts.&lt;/p&gt;
  final pulumi.Input<List<String>?>? outpostArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneInstanceType': ?controlPlaneInstanceType,
      'controlPlanePlacement':
          ?pulumi.Input.mapOptionalInputValue<
            ControlPlanePlacementResponseResponse,
            Map<String, dynamic>
          >(controlPlanePlacement, (value) => value.toMap()),
      'outpostArns': ?outpostArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneInstanceType: pulumi.decodeOptionalInput(
        map['controlPlaneInstanceType'],
        pulumi.decodeString,
      ),
      controlPlanePlacement: pulumi.decodeOptionalObjectInput(
        map['controlPlanePlacement'],
        ControlPlanePlacementResponseResponse.fromMap,
      ),
      outpostArns: pulumi.decodeOptionalInput(
        map['outpostArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
