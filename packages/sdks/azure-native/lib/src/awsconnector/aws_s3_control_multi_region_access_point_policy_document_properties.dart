// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'established_multi_region_access_point_policy.dart';
import 'proposed_multi_region_access_point_policy.dart';

/// Definition of awsS3ControlMultiRegionAccessPointPolicyDocument
class const AwsS3ControlMultiRegionAccessPointPolicyDocumentProperties({
  /// &lt;p&gt;The last established policy for the Multi-Region Access Point.&lt;/p&gt;
  final pulumi.Input<EstablishedMultiRegionAccessPointPolicy?>? established,

  /// &lt;p&gt;The proposed policy for the Multi-Region Access Point.&lt;/p&gt;
  final pulumi.Input<ProposedMultiRegionAccessPointPolicy?>? proposed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'established':
          ?pulumi.Input.mapOptionalInputValue<
            EstablishedMultiRegionAccessPointPolicy,
            Map<String, dynamic>
          >(established, (value) => value.toMap()),
      'proposed':
          ?pulumi.Input.mapOptionalInputValue<
            ProposedMultiRegionAccessPointPolicy,
            Map<String, dynamic>
          >(proposed, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      established: pulumi.decodeOptionalObjectInput(
        map['established'],
        EstablishedMultiRegionAccessPointPolicy.fromMap,
      ),
      proposed: pulumi.decodeOptionalObjectInput(
        map['proposed'],
        ProposedMultiRegionAccessPointPolicy.fromMap,
      ),
    );
  }
}
