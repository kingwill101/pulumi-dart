// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appinsights_api_key_api_key_args_doc}
/// The set of arguments for ApiKey.
/// {@endtemplate}
/// {@macro pulumi_appinsights_api_key_api_key_args_doc}
class const ApiKeyArgs({
  /// The ID of the Application Insights component on which the API key operates. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationInsightsId,

  /// Specifies the name of the Application Insights API key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the list of read permissions granted to the API key. Valid values are `agentconfig`, `aggregate`, `api`, `draft`, `extendqueries`, `search`. Please note these values are case sensitive. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? readPermissions,

  /// Specifies the list of write permissions granted to the API key. Valid values are `annotations`. Please note these values are case sensitive. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one read or write permission must be defined.
  final pulumi.Input<List<String>?>? writePermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': applicationInsightsId,
      'name': ?name,
      'readPermissions': ?readPermissions,
      'writePermissions': ?writePermissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      readPermissions: pulumi.decodeOptionalInput(
        map['readPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writePermissions: pulumi.decodeOptionalInput(
        map['writePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
