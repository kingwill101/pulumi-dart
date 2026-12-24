// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datastore.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_databasewatcher_watcher_args_doc}
/// The set of arguments for Watcher.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_watcher_args_doc}
class const WatcherArgs({
  /// The data store for collected monitoring data.
  final pulumi.Input<Datastore?>? datastore,

  /// The resource ID of a user-assigned managed identity that will be assigned to a new alert rule.
  final pulumi.Input<String?>? defaultAlertRuleIdentityResourceId,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The database watcher name.
  final pulumi.Input<String?>? watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastore':
          ?pulumi.Input.mapOptionalInputValue<Datastore, Map<String, dynamic>>(
            datastore,
            (value) => value.toMap(),
          ),
      'defaultAlertRuleIdentityResourceId': ?defaultAlertRuleIdentityResourceId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'watcherName': ?watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastore: pulumi.decodeOptionalObjectInput(
        map['datastore'],
        Datastore.fromMap,
      ),
      defaultAlertRuleIdentityResourceId: pulumi.decodeOptionalInput(
        map['defaultAlertRuleIdentityResourceId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      watcherName: pulumi.decodeOptionalInput(
        map['watcherName'],
        pulumi.decodeString,
      ),
    );
  }
}
