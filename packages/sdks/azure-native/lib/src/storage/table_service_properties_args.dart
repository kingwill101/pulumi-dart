// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rules.dart';

/// {@template pulumi_storage_table_service_properties_args_doc}
/// The set of arguments for TableServiceProperties.
/// {@endtemplate}
/// {@macro pulumi_storage_table_service_properties_args_doc}
class const TableServicePropertiesArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// Specifies CORS rules for the Table service. You can include up to five CorsRule elements in the request. If no CorsRule elements are included in the request body, all CORS rules will be deleted, and CORS will be disabled for the Table service.
  final pulumi.Input<CorsRules?>? cors,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Table Service within the specified storage account. Table Service Name must be 'default'
  final pulumi.Input<String?>? tableServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<CorsRules, Map<String, dynamic>>(
            cors,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tableServiceName': ?tableServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      cors: pulumi.decodeOptionalObjectInput(map['cors'], CorsRules.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableServiceName: pulumi.decodeOptionalInput(
        map['tableServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
