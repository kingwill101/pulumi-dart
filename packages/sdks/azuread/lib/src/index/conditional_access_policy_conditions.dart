// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions_applications.dart';
import 'conditional_access_policy_conditions_client_applications.dart';
import 'conditional_access_policy_conditions_devices.dart';
import 'conditional_access_policy_conditions_locations.dart';
import 'conditional_access_policy_conditions_platforms.dart';
import 'conditional_access_policy_conditions_users.dart';

class const ConditionalAccessPolicyConditions({
  /// An `applications` block as documented below, which specifies applications and user actions included in and excluded from the policy.
  required final pulumi.Input<ConditionalAccessPolicyConditionsApplications>
  applications,

  /// A list of authentication flow transfer methods included in the policy. Possible values are: `authenticationTransfer` and `deviceCodeFlow`.
  final pulumi.Input<List<String>?>? authenticationFlowTransferMethods,

  /// A list of client application types included in the policy. Possible values are: `all`, `browser`, `mobileAppsAndDesktopClients`, `exchangeActiveSync`, `easSupported` and `other`.
  required final pulumi.Input<List<String>> clientAppTypes,

  /// An `clientApplications` block as documented below, which specifies service principals included in and excluded from the policy.
  final pulumi.Input<ConditionalAccessPolicyConditionsClientApplications?>?
  clientApplications,

  /// A `devices` block as documented below, which describes devices to be included in and excluded from the policy. A `devices` block can be added to an existing policy, but removing the `devices` block forces a new resource to be created.
  final pulumi.Input<ConditionalAccessPolicyConditionsDevices?>? devices,

  /// The insider risk level in the policy. Possible values are: `minor`, `moderate`, `elevated`, `unknownFutureValue`.
  final pulumi.Input<String?>? insiderRiskLevels,

  /// A `locations` block as documented below, which specifies locations included in and excluded from the policy. In the Microsoft Entra admin center this condition was renamed from **Location** to **Network**; this is a portal label change only and the underlying API is unchanged. See [Conditional Access Policy: Using Network Signals](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-assignment-network) for more information.
  final pulumi.Input<ConditionalAccessPolicyConditionsLocations?>? locations,

  /// A `platforms` block as documented below, which specifies platforms included in and excluded from the policy.
  final pulumi.Input<ConditionalAccessPolicyConditionsPlatforms?>? platforms,

  /// A list of service principal sign-in risk levels included in the policy. Possible values are: `low`, `medium`, `high`, `none`, `unknownFutureValue`.
  final pulumi.Input<List<String>?>? servicePrincipalRiskLevels,

  /// A list of user sign-in risk levels included in the policy. Possible values are: `low`, `medium`, `high`, `hidden`, `none`, `unknownFutureValue`.
  final pulumi.Input<List<String>?>? signInRiskLevels,

  /// A list of user risk levels included in the policy. Possible values are: `low`, `medium`, `high`, `hidden`, `none`, `unknownFutureValue`.
  final pulumi.Input<List<String>?>? userRiskLevels,

  /// A `users` block as documented below, which specifies users, groups, and roles included in and excluded from the policy.
  required final pulumi.Input<ConditionalAccessPolicyConditionsUsers> users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applications':
          pulumi.Input.mapInputValue<
            ConditionalAccessPolicyConditionsApplications,
            Map<String, dynamic>
          >(applications, (value) => value.toMap()),
      'authenticationFlowTransferMethods': ?authenticationFlowTransferMethods,
      'clientAppTypes': clientAppTypes,
      'clientApplications':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsClientApplications,
            Map<String, dynamic>
          >(clientApplications, (value) => value.toMap()),
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsDevices,
            Map<String, dynamic>
          >(devices, (value) => value.toMap()),
      'insiderRiskLevels': ?insiderRiskLevels,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsLocations,
            Map<String, dynamic>
          >(locations, (value) => value.toMap()),
      'platforms':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsPlatforms,
            Map<String, dynamic>
          >(platforms, (value) => value.toMap()),
      'servicePrincipalRiskLevels': ?servicePrincipalRiskLevels,
      'signInRiskLevels': ?signInRiskLevels,
      'userRiskLevels': ?userRiskLevels,
      'users':
          pulumi.Input.mapInputValue<
            ConditionalAccessPolicyConditionsUsers,
            Map<String, dynamic>
          >(users, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applications: pulumi.decodeObjectInput(
        map['applications'],
        ConditionalAccessPolicyConditionsApplications.fromMap,
      ),
      authenticationFlowTransferMethods: pulumi.decodeOptionalInput(
        map['authenticationFlowTransferMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAppTypes: pulumi.decodeInput(
        map['clientAppTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientApplications: pulumi.decodeOptionalObjectInput(
        map['clientApplications'],
        ConditionalAccessPolicyConditionsClientApplications.fromMap,
      ),
      devices: pulumi.decodeOptionalObjectInput(
        map['devices'],
        ConditionalAccessPolicyConditionsDevices.fromMap,
      ),
      insiderRiskLevels: pulumi.decodeOptionalInput(
        map['insiderRiskLevels'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalObjectInput(
        map['locations'],
        ConditionalAccessPolicyConditionsLocations.fromMap,
      ),
      platforms: pulumi.decodeOptionalObjectInput(
        map['platforms'],
        ConditionalAccessPolicyConditionsPlatforms.fromMap,
      ),
      servicePrincipalRiskLevels: pulumi.decodeOptionalInput(
        map['servicePrincipalRiskLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signInRiskLevels: pulumi.decodeOptionalInput(
        map['signInRiskLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userRiskLevels: pulumi.decodeOptionalInput(
        map['userRiskLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      users: pulumi.decodeObjectInput(
        map['users'],
        ConditionalAccessPolicyConditionsUsers.fromMap,
      ),
    );
  }
}
