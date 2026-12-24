// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResourceGroupTemplateDeployment.
class const GetResourceGroupTemplateDeploymentResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The JSON Content of the Outputs of the ARM Template Deployment.
  final String? outputContent,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'outputContent': ?outputContent,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputContent: pulumi.decodeOptional(
        map['outputContent'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
