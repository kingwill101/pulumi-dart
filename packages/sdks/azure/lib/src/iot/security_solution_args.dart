// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_solution_additional_workspace.dart';
import 'security_solution_recommendations_enabled.dart';

/// {@template pulumi_iot_security_solution_security_solution_args_doc}
/// The set of arguments for SecuritySolution.
/// {@endtemplate}
/// {@macro pulumi_iot_security_solution_security_solution_args_doc}
class const SecuritySolutionArgs({
  /// A `additionalWorkspace` block as defined below.
  final pulumi.Input<List<SecuritySolutionAdditionalWorkspace>?>?
  additionalWorkspaces,

  /// A list of disabled data sources for the Iot Security Solution. Possible value is `TwinData`.
  final pulumi.Input<List<String>?>? disabledDataSources,

  /// Specifies the Display Name for this Iot Security Solution.
  required final pulumi.Input<String> displayName,

  /// Is the Iot Security Solution enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A list of data which is to exported to analytic workspace. Valid values include `RawEvents`.
  final pulumi.Input<List<String>?>? eventsToExports,

  /// Specifies the IoT Hub resource IDs to which this Iot Security Solution is applied.
  required final pulumi.Input<List<String>> iothubIds,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the Log Analytics Workspace ID to which the security data will be sent.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// Should IP addressed be unmasked in the log? Defaults to `false`.
  final pulumi.Input<bool?>? logUnmaskedIpsEnabled,

  /// Specifies the name of the Iot Security Solution. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An Azure Resource Graph query used to set the resources monitored.
  final pulumi.Input<String?>? queryForResources,

  /// A list of subscription Ids on which the user defined resources query should be executed.
  final pulumi.Input<List<String>?>? querySubscriptionIds,

  /// A `recommendationsEnabled` block of options to enable or disable as defined below.
  final pulumi.Input<SecuritySolutionRecommendationsEnabled?>?
  recommendationsEnabled,

  /// Specifies the name of the resource group in which to create the Iot Security Solution. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalWorkspaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecuritySolutionAdditionalWorkspace>,
            List<Map<String, dynamic>>
          >(
            additionalWorkspaces,
            (value) =>
                pulumi.Input.encodeList<
                  SecuritySolutionAdditionalWorkspace,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disabledDataSources': ?disabledDataSources,
      'displayName': displayName,
      'enabled': ?enabled,
      'eventsToExports': ?eventsToExports,
      'iothubIds': iothubIds,
      'location': ?location,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'logUnmaskedIpsEnabled': ?logUnmaskedIpsEnabled,
      'name': ?name,
      'queryForResources': ?queryForResources,
      'querySubscriptionIds': ?querySubscriptionIds,
      'recommendationsEnabled':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySolutionRecommendationsEnabled,
            Map<String, dynamic>
          >(recommendationsEnabled, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalWorkspaces: pulumi.decodeOptionalInput(
        map['additionalWorkspaces'],
        (value) => pulumi.decodeObjectList(
          value,
          SecuritySolutionAdditionalWorkspace.fromMap,
        ),
      ),
      disabledDataSources: pulumi.decodeOptionalInput(
        map['disabledDataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventsToExports: pulumi.decodeOptionalInput(
        map['eventsToExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iothubIds: pulumi.decodeInput(
        map['iothubIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      logUnmaskedIpsEnabled: pulumi.decodeOptionalInput(
        map['logUnmaskedIpsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryForResources: pulumi.decodeOptionalInput(
        map['queryForResources'],
        pulumi.decodeString,
      ),
      querySubscriptionIds: pulumi.decodeOptionalInput(
        map['querySubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recommendationsEnabled: pulumi.decodeOptionalObjectInput(
        map['recommendationsEnabled'],
        SecuritySolutionRecommendationsEnabled.fromMap,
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
