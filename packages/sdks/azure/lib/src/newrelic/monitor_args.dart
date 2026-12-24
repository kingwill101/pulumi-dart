// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_identity.dart';
import 'monitor_plan.dart';
import 'monitor_user.dart';

/// {@template pulumi_newrelic_monitor_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_newrelic_monitor_monitor_args_doc}
class const MonitorArgs({
  /// Specifies the source of account creation. Possible values are `LIFTR` and `NEWRELIC`. Defaults to `LIFTR`. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? accountCreationSource,

  /// Specifies the account id. Changing this forces a new Azure Native New Relic Monitor to be created.
  ///
  /// &gt; **Note:** The value of `accountId` must come from an Azure Native New Relic Monitor instance of another different subscription.
  final pulumi.Input<String?>? accountId,

  /// An `identity` block as defined below. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<MonitorIdentity?>? identity,

  /// Specifies the ingestion key of account. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? ingestionKey,

  /// Specifies the Azure Region where the Azure Native New Relic Monitor should exist. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Azure Native New Relic Monitor. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the source of org creation. Possible values are `LIFTR` and `NEWRELIC`. Defaults to `LIFTR`. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? orgCreationSource,

  /// Specifies the organization id. Changing this forces a new Azure Native New Relic Monitor to be created.
  ///
  /// &gt; **Note:** The value of `organizationId` must come from an Azure Native New Relic Monitor instance of another different subscription.
  final pulumi.Input<String?>? organizationId,

  /// A `plan` block as defined below. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<MonitorPlan> plan,

  /// Specifies the name of the Resource Group where the Azure Native New Relic Monitor should exist. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `user` block as defined below. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<MonitorUser> user,

  /// Specifies the user id. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountCreationSource': ?accountCreationSource,
      'accountId': ?accountId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ingestionKey': ?ingestionKey,
      'location': ?location,
      'name': ?name,
      'orgCreationSource': ?orgCreationSource,
      'organizationId': ?organizationId,
      'plan': pulumi.Input.mapInputValue<MonitorPlan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'resourceGroupName': resourceGroupName,
      'user': pulumi.Input.mapInputValue<MonitorUser, Map<String, dynamic>>(
        user,
        (value) => value.toMap(),
      ),
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountCreationSource: pulumi.decodeOptionalInput(
        map['accountCreationSource'],
        pulumi.decodeString,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MonitorIdentity.fromMap,
      ),
      ingestionKey: pulumi.decodeOptionalInput(
        map['ingestionKey'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgCreationSource: pulumi.decodeOptionalInput(
        map['orgCreationSource'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeObjectInput(map['plan'], MonitorPlan.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeObjectInput(map['user'], MonitorUser.fromMap),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
