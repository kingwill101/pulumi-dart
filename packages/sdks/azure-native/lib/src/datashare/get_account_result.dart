// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time at which the account was created.
  final String? createdAt,

  /// The resource id of the azure resource
  final String? id,

  /// Identity Info on the Account
  final IdentityResponse? identity,

  /// Location of the azure resource.
  final String? location,

  /// Name of the azure resource
  final String? name,

  /// Provisioning state of the Account
  final String? provisioningState,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Tags on the azure resource.
  final Map<String, String>? tags,

  /// Type of the azure resource
  final String? type,

  /// Email of the user who created the resource
  final String? userEmail,

  /// Name of the user who created the resource
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userEmail': ?userEmail,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
