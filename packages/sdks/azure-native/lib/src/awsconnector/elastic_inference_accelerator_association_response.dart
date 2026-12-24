// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ElasticInferenceAcceleratorAssociation
class const ElasticInferenceAcceleratorAssociationResponse({
  /// &lt;p&gt; The Amazon Resource Name (ARN) of the elastic inference accelerator. &lt;/p&gt;
  final pulumi.Input<String?>? elasticInferenceAcceleratorArn,

  /// &lt;p&gt; The ID of the association. &lt;/p&gt;
  final pulumi.Input<String?>? elasticInferenceAcceleratorAssociationId,

  /// &lt;p&gt; The state of the elastic inference accelerator. &lt;/p&gt;
  final pulumi.Input<String?>? elasticInferenceAcceleratorAssociationState,

  /// &lt;p&gt; The time at which the elastic inference accelerator is associated with an instance. &lt;/p&gt;
  final pulumi.Input<String?>? elasticInferenceAcceleratorAssociationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticInferenceAcceleratorArn': ?elasticInferenceAcceleratorArn,
      'elasticInferenceAcceleratorAssociationId':
          ?elasticInferenceAcceleratorAssociationId,
      'elasticInferenceAcceleratorAssociationState':
          ?elasticInferenceAcceleratorAssociationState,
      'elasticInferenceAcceleratorAssociationTime':
          ?elasticInferenceAcceleratorAssociationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticInferenceAcceleratorArn: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorArn'],
        pulumi.decodeString,
      ),
      elasticInferenceAcceleratorAssociationId: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorAssociationId'],
        pulumi.decodeString,
      ),
      elasticInferenceAcceleratorAssociationState: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorAssociationState'],
        pulumi.decodeString,
      ),
      elasticInferenceAcceleratorAssociationTime: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorAssociationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
