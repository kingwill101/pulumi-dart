// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getShare.
class const GetShareResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time at which the share was created.
  final String? createdAt,

  /// Share description.
  final String? description,

  /// The resource id of the azure resource
  final String? id,

  /// Name of the azure resource
  final String? name,

  /// Gets or sets the provisioning state
  final String? provisioningState,

  /// Share kind.
  final String? shareKind,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Share terms.
  final String? terms,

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
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'shareKind': ?shareKind,
      'systemData': ?systemData?.toMap(),
      'terms': ?terms,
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shareKind: pulumi.decodeOptional(map['shareKind'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      terms: pulumi.decodeOptional(map['terms'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
