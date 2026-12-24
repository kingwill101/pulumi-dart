// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_managed_server_dns_alias_args_doc}
/// The set of arguments for ManagedServerDnsAlias.
/// {@endtemplate}
/// {@macro pulumi_sql_managed_server_dns_alias_args_doc}
class ManagedServerDnsAliasArgs {
  /// Whether or not DNS record should be created for this alias.
  final pulumi.Input<bool?>? createDnsRecord;
  final pulumi.Input<String?>? dnsAliasName;

  /// The name of the managed instance.
  final pulumi.Input<String> managedInstanceName;

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  final pulumi.Input<String> resourceGroupName;

  /// Creates a new [ManagedServerDnsAliasArgs].
  /// [createDnsRecord] Whether or not DNS record should be created for this alias.
  /// [dnsAliasName] Optional.
  /// [managedInstanceName] The name of the managed instance.
  /// [resourceGroupName] The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  new({
    pulumi.Input<bool?>? createDnsRecord,
    this.dnsAliasName,
    required this.managedInstanceName,
    required this.resourceGroupName,
  }) : createDnsRecord = createDnsRecord ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createDnsRecord': ?createDnsRecord,
      'dnsAliasName': ?dnsAliasName,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createDnsRecord: pulumi.decodeOptionalInput(
        map['createDnsRecord'],
        pulumi.decodeBool,
      ),
      dnsAliasName: pulumi.decodeOptionalInput(
        map['dnsAliasName'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
