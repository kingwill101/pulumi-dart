// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_properties.dart';
import 'saas_properties.dart';

/// {@template pulumi_programmableconnectivity_operator_api_connection_args_doc}
/// The set of arguments for OperatorApiConnection.
/// {@endtemplate}
/// {@macro pulumi_programmableconnectivity_operator_api_connection_args_doc}
class const OperatorApiConnectionArgs({
  /// Type of the account the user has with the Operator's Network API infrastructure. AzureManaged | UserManaged.
  required final pulumi.Input<dynamic> accountType,

  /// Application ID of the App Developer that is registered with the Operator in a specific country/region.
  final pulumi.Input<String?>? appId,

  /// Application secret linked to the 'appId'. This should be stored securely and is not returned back when the resource information is read.
  final pulumi.Input<String?>? appSecret,

  /// Details about the Application that would use the Operator's Network APIs.
  final pulumi.Input<ApplicationProperties?>? configuredApplication,

  /// Reference to the APC Gateway resource ID.
  required final pulumi.Input<String> gatewayId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Azure Programmable Connectivity (APC) Operator API Connection Name.
  final pulumi.Input<String?>? operatorApiConnectionName,

  /// Reference to the Operator API Plan Resource ID.
  required final pulumi.Input<String> operatorApiPlanId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Details about the SaaS offer purchased from the marketplace.
  final pulumi.Input<SaasProperties?>? saasProperties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountType': accountType,
      'appId': ?appId,
      'appSecret': ?appSecret,
      'configuredApplication':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProperties,
            Map<String, dynamic>
          >(configuredApplication, (value) => value.toMap()),
      'gatewayId': gatewayId,
      'location': ?location,
      'operatorApiConnectionName': ?operatorApiConnectionName,
      'operatorApiPlanId': operatorApiPlanId,
      'resourceGroupName': resourceGroupName,
      'saasProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SaasProperties,
            Map<String, dynamic>
          >(saasProperties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountType: pulumi.decodeInput(map['accountType'], (value) => value),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeOptionalInput(
        map['appSecret'],
        pulumi.decodeString,
      ),
      configuredApplication: pulumi.decodeOptionalObjectInput(
        map['configuredApplication'],
        ApplicationProperties.fromMap,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      operatorApiConnectionName: pulumi.decodeOptionalInput(
        map['operatorApiConnectionName'],
        pulumi.decodeString,
      ),
      operatorApiPlanId: pulumi.decodeInput(
        map['operatorApiPlanId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      saasProperties: pulumi.decodeOptionalObjectInput(
        map['saasProperties'],
        SaasProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
