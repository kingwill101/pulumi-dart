// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the EnterpriseKnowledgeGraph.
class const EnterpriseKnowledgeGraphPropertiesResponse({
  /// The description of the EnterpriseKnowledgeGraph
  final pulumi.Input<String?>? description,

  /// Specifies the metadata  of the resource.
  final pulumi.Input<dynamic>? metadata,

  /// The state of EnterpriseKnowledgeGraph provisioning
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'metadata': ?metadata,
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
