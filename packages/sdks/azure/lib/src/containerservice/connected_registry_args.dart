// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_registry_notification.dart';

/// {@template pulumi_containerservice_connected_registry_connected_registry_args_doc}
/// The set of arguments for ConnectedRegistry.
/// {@endtemplate}
/// {@macro pulumi_containerservice_connected_registry_connected_registry_args_doc}
class const ConnectedRegistryArgs({
  /// Should the log auditing be enabled?
  final pulumi.Input<bool?>? auditLogEnabled,

  /// Specifies a list of IDs of Container Registry Tokens, which are meant to be used by the clients to connect to the Connected Registry.
  final pulumi.Input<List<String>?>? clientTokenIds,

  /// The ID of the Container Registry that this Connected Registry will reside in. Changing this forces a new Container Connected Registry to be created.
  ///
  /// &gt; **Note:** If `parentRegistryId` is not specified, the Connected Registry will be connected to the Container Registry identified by `containerRegistryId`.
  required final pulumi.Input<String> containerRegistryId,

  /// The verbosity of the logs. Possible values are `None`, `Debug`, `Information`, `Warning` and `Error`. Defaults to `None`.
  final pulumi.Input<String?>? logLevel,

  /// The mode of the Connected Registry. Possible values are `Mirror`, `ReadOnly`, `ReadWrite` and `Registry`. Changing this forces a new Container Connected Registry to be created. Defaults to `ReadWrite`.
  final pulumi.Input<String?>? mode,

  /// The name which should be used for this Container Connected Registry. Changing this forces a new Container Connected Registry to be created.
  final pulumi.Input<String?>? name,

  /// One or more `notification` blocks as defined below.
  final pulumi.Input<List<ConnectedRegistryNotification>?>? notifications,

  /// The ID of the parent registry. This can be either a Container Registry ID or a Connected Registry ID. Changing this forces a new Container Connected Registry to be created.
  final pulumi.Input<String?>? parentRegistryId,

  /// The period of time (in form of ISO8601) for which a message is available to sync before it is expired. Allowed range is from `P1D` to `P90D`. Defaults to `P1D`.
  final pulumi.Input<String?>? syncMessageTtl,

  /// The cron expression indicating the schedule that the Connected Registry will sync with its parent. Defaults to `* * * * *`.
  final pulumi.Input<String?>? syncSchedule,

  /// The ID of the Container Registry Token which is used for synchronizing the Connected Registry. Changing this forces a new Container Connected Registry to be created.
  required final pulumi.Input<String> syncTokenId,

  /// The time window (in form of ISO8601) during which sync is enabled for each schedule occurrence. Allowed range is from `PT3H` to `P7D`.
  final pulumi.Input<String?>? syncWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogEnabled': ?auditLogEnabled,
      'clientTokenIds': ?clientTokenIds,
      'containerRegistryId': containerRegistryId,
      'logLevel': ?logLevel,
      'mode': ?mode,
      'name': ?name,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectedRegistryNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectedRegistryNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentRegistryId': ?parentRegistryId,
      'syncMessageTtl': ?syncMessageTtl,
      'syncSchedule': ?syncSchedule,
      'syncTokenId': syncTokenId,
      'syncWindow': ?syncWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogEnabled: pulumi.decodeOptionalInput(
        map['auditLogEnabled'],
        pulumi.decodeBool,
      ),
      clientTokenIds: pulumi.decodeOptionalInput(
        map['clientTokenIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerRegistryId: pulumi.decodeInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectedRegistryNotification.fromMap,
        ),
      ),
      parentRegistryId: pulumi.decodeOptionalInput(
        map['parentRegistryId'],
        pulumi.decodeString,
      ),
      syncMessageTtl: pulumi.decodeOptionalInput(
        map['syncMessageTtl'],
        pulumi.decodeString,
      ),
      syncSchedule: pulumi.decodeOptionalInput(
        map['syncSchedule'],
        pulumi.decodeString,
      ),
      syncTokenId: pulumi.decodeInput(map['syncTokenId'], pulumi.decodeString),
      syncWindow: pulumi.decodeOptionalInput(
        map['syncWindow'],
        pulumi.decodeString,
      ),
    );
  }
}
