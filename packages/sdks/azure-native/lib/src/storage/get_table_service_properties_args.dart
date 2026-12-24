// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_table_service_properties_args_doc}
/// Arguments for getTableServiceProperties.
/// {@endtemplate}
/// {@macro pulumi_storage_get_table_service_properties_args_doc}
class const GetTableServicePropertiesArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Table Service within the specified storage account. Table Service Name must be 'default'
  required final pulumi.Input<String> tableServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'tableServiceName': tableServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableServiceName: pulumi.decodeInput(
        map['tableServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
