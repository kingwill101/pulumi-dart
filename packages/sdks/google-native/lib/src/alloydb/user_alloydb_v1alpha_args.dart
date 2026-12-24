// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_user_type_alloydb_v1alpha.dart';

/// {@template pulumi_alloydb_v1alpha_user_alloydb_v1alpha_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_alloydb_v1alpha_user_alloydb_v1alpha_args_doc}
class const UserAlloydbV1alphaArgs({
  required final pulumi.Input<String> clusterId,

  /// Optional. List of database roles this user has. The database role strings are subject to the PostgreSQL naming conventions.
  final pulumi.Input<List<String>?>? databaseRoles,
  final pulumi.Input<String?>? location,

  /// Input only. Password for the user.
  final pulumi.Input<String?>? password,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Required. ID of the requesting object.
  required final pulumi.Input<String> userId,

  /// Optional. Type of this user.
  final pulumi.Input<UserUserTypeAlloydbV1alpha?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'databaseRoles': ?databaseRoles,
      'location': ?location,
      'password': ?password,
      'project': ?project,
      'requestId': ?requestId,
      'userId': userId,
      'userType':
          ?pulumi.Input.mapOptionalInputValue<
            UserUserTypeAlloydbV1alpha,
            String
          >(userType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      databaseRoles: pulumi.decodeOptionalInput(
        map['databaseRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userType: pulumi.decodeEnumOptionalInput(
        map['userType'],
        UserUserTypeAlloydbV1alpha.fromValue,
      ),
    );
  }
}
