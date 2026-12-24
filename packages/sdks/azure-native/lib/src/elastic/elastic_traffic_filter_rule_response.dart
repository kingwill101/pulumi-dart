// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic traffic filter rule object
class const ElasticTrafficFilterRuleResponse({
  /// Guid of Private Endpoint in the elastic filter rule
  final pulumi.Input<String?>? azureEndpointGuid,

  /// Name of the Private Endpoint in the elastic filter rule
  final pulumi.Input<String?>? azureEndpointName,

  /// Description of the elastic filter rule
  final pulumi.Input<String?>? description,

  /// Id of the elastic filter rule
  final pulumi.Input<String?>? id,

  /// IP of the elastic filter rule
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureEndpointGuid': ?azureEndpointGuid,
      'azureEndpointName': ?azureEndpointName,
      'description': ?description,
      'id': ?id,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureEndpointGuid: pulumi.decodeOptionalInput(
        map['azureEndpointGuid'],
        pulumi.decodeString,
      ),
      azureEndpointName: pulumi.decodeOptionalInput(
        map['azureEndpointName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
