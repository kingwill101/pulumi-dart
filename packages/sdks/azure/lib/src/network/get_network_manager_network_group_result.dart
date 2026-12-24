// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkManagerNetworkGroup.
class const GetNetworkManagerNetworkGroupResult({
  /// A description of the Network Manager Network Group.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The member type of the Network Manager Network Group.
  final String? memberType,
  final String? name,
  final String? networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'memberType': ?memberType,
      'name': ?name,
      'networkManagerId': ?networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      memberType: pulumi.decodeOptional(map['memberType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeOptional(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
