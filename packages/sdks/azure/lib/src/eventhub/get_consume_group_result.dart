// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConsumeGroup.
class const GetConsumeGroupResult({
  final String? eventhubName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? namespaceName,
  final String? resourceGroupName,

  /// Specifies the user metadata.
  final String? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': ?eventhubName,
      'id': ?id,
      'name': ?name,
      'namespaceName': ?namespaceName,
      'resourceGroupName': ?resourceGroupName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubName: pulumi.decodeOptional(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptional(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
