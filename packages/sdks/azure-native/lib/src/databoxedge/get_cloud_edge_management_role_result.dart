// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCloudEdgeManagementRole.
class const GetCloudEdgeManagementRoleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Edge Profile of the resource
  final EdgeProfileResponse? edgeProfile,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Role type.
  /// Expected value is 'CloudEdgeManagement'.
  final String? kind,

  /// Local Edge Management Status
  final String? localManagementStatus,

  /// The object name.
  final String? name,

  /// Role status.
  final String? roleStatus,

  /// Metadata pertaining to creation and last modification of Role
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'edgeProfile': ?edgeProfile?.toMap(),
      'id': ?id,
      'kind': ?kind,
      'localManagementStatus': ?localManagementStatus,
      'name': ?name,
      'roleStatus': ?roleStatus,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      edgeProfile: pulumi.decodeNullableObject(
        map['edgeProfile'],
        EdgeProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      localManagementStatus: pulumi.decodeOptional(
        map['localManagementStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      roleStatus: pulumi.decodeOptional(map['roleStatus'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
