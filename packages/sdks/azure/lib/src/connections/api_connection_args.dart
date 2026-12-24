// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connections_api_connection_api_connection_args_doc}
/// The set of arguments for ApiConnection.
/// {@endtemplate}
/// {@macro pulumi_connections_api_connection_api_connection_args_doc}
class const ApiConnectionArgs({
  /// A display name for this API Connection.
  final pulumi.Input<String?>? displayName,

  /// The ID of the Managed API which this API Connection is linked to. Changing this forces a new API Connection to be created.
  required final pulumi.Input<String> managedApiId,

  /// The Name which should be used for this API Connection. Changing this forces a new API Connection to be created.
  final pulumi.Input<String?>? name,

  /// A map of parameter values associated with this API Connection.
  ///
  /// &gt; **Note:** The Azure API doesn't return sensitive parameters in the API response which can lead to a diff, as such you may need to use Terraform's `ignoreChanges` functionality on this field as shown in the Example Usage above.
  final pulumi.Input<Map<String, String>?>? parameterValues,

  /// The name of the Resource Group where this API Connection should exist. Changing this forces a new API Connection to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the API Connection.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'managedApiId': managedApiId,
      'name': ?name,
      'parameterValues': ?parameterValues,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managedApiId: pulumi.decodeInput(
        map['managedApiId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
