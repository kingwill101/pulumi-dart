// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amount_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStudent.
class const GetStudentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Student Budget
  final AmountResponse? budget,

  /// Date student was added to the lab
  final String? effectiveDate,

  /// Student Email
  final String? email,

  /// Date this student is set to expire from the lab.
  final String? expirationDate,

  /// First Name
  final String? firstName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Last Name
  final String? lastName,

  /// The name of the resource
  final String? name,

  /// Student Role
  final String? role,

  /// Student Lab Status
  final String? status,

  /// Subscription alias
  final String? subscriptionAlias,

  /// Subscription Id
  final String? subscriptionId,

  /// subscription invite last sent date
  final String? subscriptionInviteLastSentDate,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'budget': ?budget?.toMap(),
      'effectiveDate': ?effectiveDate,
      'email': ?email,
      'expirationDate': ?expirationDate,
      'firstName': ?firstName,
      'id': ?id,
      'lastName': ?lastName,
      'name': ?name,
      'role': ?role,
      'status': ?status,
      'subscriptionAlias': ?subscriptionAlias,
      'subscriptionId': ?subscriptionId,
      'subscriptionInviteLastSentDate': ?subscriptionInviteLastSentDate,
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
      budget: pulumi.decodeNullableObject(
        map['budget'],
        AmountResponse.fromMap,
      ),
      effectiveDate: pulumi.decodeOptional(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subscriptionAlias: pulumi.decodeOptional(
        map['subscriptionAlias'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionInviteLastSentDate: pulumi.decodeOptional(
        map['subscriptionInviteLastSentDate'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
