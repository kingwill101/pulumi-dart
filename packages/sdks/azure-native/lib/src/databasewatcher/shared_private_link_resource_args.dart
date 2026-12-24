// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasewatcher_shared_private_link_resource_args_doc}
/// The set of arguments for SharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_shared_private_link_resource_args_doc}
class const SharedPrivateLinkResourceArgs({
  /// The DNS zone segment to be included in the DNS name of the shared private link. Value is required for Azure Data Explorer clusters and SQL managed instances, and must be omitted for SQL logical servers and key vaults. The value is the second segment of the host FQDN name of the resource that the shared private link resource is for. For example: if the host name is 'adx-cluster-21187695.eastus.kusto.windows.net', then the value is 'eastus'; if the host name is 'sql-mi-23961134.767d5869f605.database.windows.net', then the value is '767d5869f605'.
  final pulumi.Input<String?>? dnsZone,

  /// The group id from the provider of resource the shared private link resource is for.
  required final pulumi.Input<String> groupId,

  /// The resource ID of the resource the shared private link resource is for.
  required final pulumi.Input<String> privateLinkResourceId,

  /// The request message for requesting approval of the shared private link resource.
  required final pulumi.Input<String> requestMessage,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Shared Private Link resource name.
  final pulumi.Input<String?>? sharedPrivateLinkResourceName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsZone': ?dnsZone,
      'groupId': groupId,
      'privateLinkResourceId': privateLinkResourceId,
      'requestMessage': requestMessage,
      'resourceGroupName': resourceGroupName,
      'sharedPrivateLinkResourceName': ?sharedPrivateLinkResourceName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsZone: pulumi.decodeOptionalInput(map['dnsZone'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResourceName: pulumi.decodeOptionalInput(
        map['sharedPrivateLinkResourceName'],
        pulumi.decodeString,
      ),
      watcherName: pulumi.decodeInput(map['watcherName'], pulumi.decodeString),
    );
  }
}
