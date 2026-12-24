// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logger_application_insights.dart';
import 'logger_eventhub.dart';

/// Input properties used for looking up and filtering Logger resources.
class const LoggerState({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// An `applicationInsights` block as documented below. Changing this forces a new resource to be created.
  final pulumi.Input<LoggerApplicationInsights?>? applicationInsights,

  /// Specifies whether records should be buffered in the Logger prior to publishing. Defaults to `true`.
  final pulumi.Input<bool?>? buffered,

  /// A description of this Logger.
  final pulumi.Input<String?>? description,

  /// An `eventhub` block as documented below. Changing this forces a new resource to be created.
  final pulumi.Input<LoggerEventhub?>? eventhub,

  /// The name of this Logger, which must be unique within the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The target resource id which will be linked in the API-Management portal page. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'applicationInsights':
          ?pulumi.Input.mapOptionalInputValue<
            LoggerApplicationInsights,
            Map<String, dynamic>
          >(applicationInsights, (value) => value.toMap()),
      'buffered': ?buffered,
      'description': ?description,
      'eventhub':
          ?pulumi.Input.mapOptionalInputValue<
            LoggerEventhub,
            Map<String, dynamic>
          >(eventhub, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      applicationInsights: pulumi.decodeOptionalObjectInput(
        map['applicationInsights'],
        LoggerApplicationInsights.fromMap,
      ),
      buffered: pulumi.decodeOptionalInput(map['buffered'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eventhub: pulumi.decodeOptionalObjectInput(
        map['eventhub'],
        LoggerEventhub.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
