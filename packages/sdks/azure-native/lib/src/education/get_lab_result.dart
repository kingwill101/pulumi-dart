// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amount_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLab.
class const GetLabResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Default monetary cap for each student in this lab
  final AmountResponse? budgetPerStudent,

  /// The type of currency being used for the value.
  final String? currency,

  /// Detail description of this lab
  final String? description,

  /// Lab Display Name
  final String? displayName,

  /// Lab creation date
  final String? effectiveDate,

  /// Default expiration date for each student in this lab
  final String? expirationDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// invitation code for redeemable lab
  final String? invitationCode,

  /// the total number of students that can be accepted to the lab.
  final double? maxStudentCount,

  /// The name of the resource
  final String? name,

  /// The status of this lab
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Total budget
  final AmountResponse? totalBudget,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Amount value.
  final double? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'budgetPerStudent': ?budgetPerStudent?.toMap(),
      'currency': ?currency,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveDate': ?effectiveDate,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'invitationCode': ?invitationCode,
      'maxStudentCount': ?maxStudentCount,
      'name': ?name,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'totalBudget': ?totalBudget?.toMap(),
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      budgetPerStudent: pulumi.decodeNullableObject(
        map['budgetPerStudent'],
        AmountResponse.fromMap,
      ),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveDate: pulumi.decodeOptional(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invitationCode: pulumi.decodeOptional(
        map['invitationCode'],
        pulumi.decodeString,
      ),
      maxStudentCount: pulumi.decodeOptional(
        map['maxStudentCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      totalBudget: pulumi.decodeNullableObject(
        map['totalBudget'],
        AmountResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeNumber),
    );
  }
}
