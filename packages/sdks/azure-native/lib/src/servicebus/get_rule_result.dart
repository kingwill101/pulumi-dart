// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_response.dart';
import 'correlation_filter_response.dart';
import 'sql_filter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRule.
class const GetRuleResult({
  /// Represents the filter actions which are allowed for the transformation of a message that have been matched by a filter expression.
  final ActionResponse? action,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties of correlationFilter
  final CorrelationFilterResponse? correlationFilter,

  /// Filter type that is evaluated against a BrokeredMessage.
  final String? filterType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Properties of sqlFilter
  final SqlFilterResponse? sqlFilter,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'correlationFilter': ?correlationFilter?.toMap(),
      'filterType': ?filterType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'sqlFilter': ?sqlFilter?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeNullableObject(
        map['action'],
        ActionResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      correlationFilter: pulumi.decodeNullableObject(
        map['correlationFilter'],
        CorrelationFilterResponse.fromMap,
      ),
      filterType: pulumi.decodeOptional(map['filterType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sqlFilter: pulumi.decodeNullableObject(
        map['sqlFilter'],
        SqlFilterResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
