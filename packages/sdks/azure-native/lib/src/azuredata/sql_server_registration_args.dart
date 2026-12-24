// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredata_sql_server_registration_args_doc}
/// The set of arguments for SqlServerRegistration.
/// {@endtemplate}
/// {@macro pulumi_azuredata_sql_server_registration_args_doc}
class const SqlServerRegistrationArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Optional Properties as JSON string
  final pulumi.Input<String?>? propertyBag,

  /// Resource Group Name
  final pulumi.Input<String?>? resourceGroup,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Server registration.
  final pulumi.Input<String?>? sqlServerRegistrationName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'propertyBag': ?propertyBag,
      'resourceGroup': ?resourceGroup,
      'resourceGroupName': resourceGroupName,
      'sqlServerRegistrationName': ?sqlServerRegistrationName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      propertyBag: pulumi.decodeOptionalInput(
        map['propertyBag'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerRegistrationName: pulumi.decodeOptionalInput(
        map['sqlServerRegistrationName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
