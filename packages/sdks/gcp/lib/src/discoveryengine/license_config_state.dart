// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_config_end_date.dart';
import 'license_config_start_date.dart';

/// Input properties used for looking up and filtering LicenseConfig resources.
class const LicenseConfigState({
  /// Whether the license config should be auto renewed when it reaches the end date.
  final pulumi.Input<bool?>? autoRenew,

  /// The planned end date.
  /// Structure is documented below.
  final pulumi.Input<LicenseConfigEndDate?>? endDate,

  /// Whether the license config is for free trial.
  final pulumi.Input<bool?>? freeTrial,

  /// Timestamp of the most recent user-initiated update.
  final pulumi.Input<String?>? lastUserUpdateTime,

  /// The unique id of the license config.
  final pulumi.Input<String?>? licenseConfigId,

  /// Number of licenses purchased.
  final pulumi.Input<int?>? licenseCount,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// The unique full resource name of the license config. Values are of the format
  /// `projects/{project}/locations/{location}/licenseConfigs/{license_config}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The start date.
  /// Structure is documented below.
  final pulumi.Input<LicenseConfigStartDate?>? startDate,

  /// Subscription term.
  /// Possible values are: `SUBSCRIPTION_TERM_UNSPECIFIED`, `SUBSCRIPTION_TERM_ONE_MONTH`, `SUBSCRIPTION_TERM_ONE_YEAR`, `SUBSCRIPTION_TERM_THREE_YEARS`, `SUBSCRIPTION_TERM_THREE_MONTHS`, `SUBSCRIPTION_TERM_FOURTEEN_DAYS`, `SUBSCRIPTION_TERM_CUSTOM`.
  final pulumi.Input<String?>? subscriptionTerm,

  /// Subscription tier information for the license config.
  /// Possible values are: `SUBSCRIPTION_TIER_UNSPECIFIED`, `SUBSCRIPTION_TIER_SEARCH`, `SUBSCRIPTION_TIER_SEARCH_AND_ASSISTANT`, `SUBSCRIPTION_TIER_NOTEBOOK_LM`, `SUBSCRIPTION_TIER_FRONTLINE_WORKER`, `SUBSCRIPTION_TIER_AGENTSPACE_STARTER`, `SUBSCRIPTION_TIER_AGENTSPACE_BUSINESS`, `SUBSCRIPTION_TIER_ENTERPRISE`, `SUBSCRIPTION_TIER_EDU`, `SUBSCRIPTION_TIER_EDU_PRO`.
  final pulumi.Input<String?>? subscriptionTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'endDate':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseConfigEndDate,
            Map<String, dynamic>
          >(endDate, (value) => value.toMap()),
      'freeTrial': ?freeTrial,
      'lastUserUpdateTime': ?lastUserUpdateTime,
      'licenseConfigId': ?licenseConfigId,
      'licenseCount': ?licenseCount,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'startDate':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseConfigStartDate,
            Map<String, dynamic>
          >(startDate, (value) => value.toMap()),
      'subscriptionTerm': ?subscriptionTerm,
      'subscriptionTier': ?subscriptionTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      endDate: pulumi.decodeOptionalObjectInput(
        map['endDate'],
        LicenseConfigEndDate.fromMap,
      ),
      freeTrial: pulumi.decodeOptionalInput(
        map['freeTrial'],
        pulumi.decodeBool,
      ),
      lastUserUpdateTime: pulumi.decodeOptionalInput(
        map['lastUserUpdateTime'],
        pulumi.decodeString,
      ),
      licenseConfigId: pulumi.decodeOptionalInput(
        map['licenseConfigId'],
        pulumi.decodeString,
      ),
      licenseCount: pulumi.decodeOptionalInput(
        map['licenseCount'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalObjectInput(
        map['startDate'],
        LicenseConfigStartDate.fromMap,
      ),
      subscriptionTerm: pulumi.decodeOptionalInput(
        map['subscriptionTerm'],
        pulumi.decodeString,
      ),
      subscriptionTier: pulumi.decodeOptionalInput(
        map['subscriptionTier'],
        pulumi.decodeString,
      ),
    );
  }
}
