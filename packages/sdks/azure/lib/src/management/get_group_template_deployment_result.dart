// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGroupTemplateDeployment.
class const GetGroupTemplateDeploymentResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managementGroupId,
  final String? name,

  /// The JSON Content of the Outputs of the ARM Template Deployment.
  final String? outputContent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managementGroupId': ?managementGroupId,
      'name': ?name,
      'outputContent': ?outputContent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managementGroupId: pulumi.decodeOptional(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputContent: pulumi.decodeOptional(
        map['outputContent'],
        pulumi.decodeString,
      ),
    );
  }
}
