// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAttachedNetwork.
class const GetAttachedNetworkResult({
  final String? devCenterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The ID of the attached Dev Center Network Connection.
  final String? networkConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': ?devCenterId,
      'id': ?id,
      'name': ?name,
      'networkConnectionId': ?networkConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeOptional(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConnectionId: pulumi.decodeOptional(
        map['networkConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
