// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_nfs_access_point_access_policy.dart';

/// Result data returned by getNfsAccessPoint.
class const GetNfsAccessPointResult({
  final List<GetNfsAccessPointAccessPolicy>? accessPolicies,
  final String? createdAt,
  final String? id,
  final bool? isDefault,
  final String? name,
  final String? path,
  final String? shareId,
  final String? status,
  final String? updatedAt,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?switch (accessPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNfsAccessPointAccessPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'path': ?path,
      'shareId': ?shareId,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptional(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNfsAccessPointAccessPolicy.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
