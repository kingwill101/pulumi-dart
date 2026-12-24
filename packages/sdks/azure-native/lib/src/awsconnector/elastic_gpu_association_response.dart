// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ElasticGpuAssociation
class const ElasticGpuAssociationResponse({
  /// &lt;p&gt;The ID of the association.&lt;/p&gt;
  final pulumi.Input<String?>? elasticGpuAssociationId,

  /// &lt;p&gt;The state of the association between the instance and the Elastic Graphics accelerator.&lt;/p&gt;
  final pulumi.Input<String?>? elasticGpuAssociationState,

  /// &lt;p&gt;The time the Elastic Graphics accelerator was associated with the instance.&lt;/p&gt;
  final pulumi.Input<String?>? elasticGpuAssociationTime,

  /// &lt;p&gt;The ID of the Elastic Graphics accelerator.&lt;/p&gt;
  final pulumi.Input<String?>? elasticGpuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticGpuAssociationId': ?elasticGpuAssociationId,
      'elasticGpuAssociationState': ?elasticGpuAssociationState,
      'elasticGpuAssociationTime': ?elasticGpuAssociationTime,
      'elasticGpuId': ?elasticGpuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticGpuAssociationId: pulumi.decodeOptionalInput(
        map['elasticGpuAssociationId'],
        pulumi.decodeString,
      ),
      elasticGpuAssociationState: pulumi.decodeOptionalInput(
        map['elasticGpuAssociationState'],
        pulumi.decodeString,
      ),
      elasticGpuAssociationTime: pulumi.decodeOptionalInput(
        map['elasticGpuAssociationTime'],
        pulumi.decodeString,
      ),
      elasticGpuId: pulumi.decodeOptionalInput(
        map['elasticGpuId'],
        pulumi.decodeString,
      ),
    );
  }
}
