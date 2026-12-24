// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret_response.dart';
import 'share_access_right_response.dart';
import 'system_data_response.dart';

/// Result data returned by getUser.
class const GetUserResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The password details.
  final AsymmetricEncryptedSecretResponse? encryptedPassword,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The object name.
  final String? name,

  /// List of shares that the user has rights on. This field should not be specified during user creation.
  final List<ShareAccessRightResponse>? shareAccessRights,

  /// Metadata pertaining to creation and last modification of User
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,

  /// Type of the user.
  final String? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'encryptedPassword': ?encryptedPassword?.toMap(),
      'id': ?id,
      'name': ?name,
      'shareAccessRights': ?switch (shareAccessRights) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ShareAccessRightResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      encryptedPassword: pulumi.decodeNullableObject(
        map['encryptedPassword'],
        AsymmetricEncryptedSecretResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      shareAccessRights: pulumi.decodeOptional(
        map['shareAccessRights'],
        (value) =>
            pulumi.decodeObjectList(value, ShareAccessRightResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userType: pulumi.decodeOptional(map['userType'], pulumi.decodeString),
    );
  }
}
