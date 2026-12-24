// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'established_multi_region_access_point_policy_response.dart';
import 'proposed_multi_region_access_point_policy_response.dart';

/// Definition of awsS3ControlMultiRegionAccessPointPolicyDocument
class const AwsS3ControlMultiRegionAccessPointPolicyDocumentPropertiesResponse({
  /// &lt;p&gt;The last established policy for the Multi-Region Access Point.&lt;/p&gt;
  final pulumi.Input<EstablishedMultiRegionAccessPointPolicyResponse?>?
  established,

  /// &lt;p&gt;The proposed policy for the Multi-Region Access Point.&lt;/p&gt;
  final pulumi.Input<ProposedMultiRegionAccessPointPolicyResponse?>? proposed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'established':
          ?pulumi.Input.mapOptionalInputValue<
            EstablishedMultiRegionAccessPointPolicyResponse,
            Map<String, dynamic>
          >(established, (value) => value.toMap()),
      'proposed':
          ?pulumi.Input.mapOptionalInputValue<
            ProposedMultiRegionAccessPointPolicyResponse,
            Map<String, dynamic>
          >(proposed, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      established: pulumi.decodeOptionalObjectInput(
        map['established'],
        EstablishedMultiRegionAccessPointPolicyResponse.fromMap,
      ),
      proposed: pulumi.decodeOptionalObjectInput(
        map['proposed'],
        ProposedMultiRegionAccessPointPolicyResponse.fromMap,
      ),
    );
  }
}
