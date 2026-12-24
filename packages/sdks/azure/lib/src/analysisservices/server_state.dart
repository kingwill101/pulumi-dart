// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_ipv4_firewall_rule.dart';

/// Input properties used for looking up and filtering Server resources.
class const ServerState({
  /// List of email addresses of admin users.
  final pulumi.Input<List<String>?>? adminUsers,

  /// URI and SAS token for a blob container to store backups.
  final pulumi.Input<String?>? backupBlobContainerUri,

  /// One or more `ipv4FirewallRule` block(s) as defined below.
  final pulumi.Input<List<ServerIpv4FirewallRule>?>? ipv4FirewallRules,

  /// The Azure location where the Analysis Services Server exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Analysis Services Server. Only lowercase Alphanumeric characters allowed, starting with a letter. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Indicates if the Power BI service is allowed to access or not.
  ///
  /// &gt; **Note:** `powerBiServiceEnabled` is required when `ipv4FirewallRule` is defined.
  final pulumi.Input<bool?>? powerBiServiceEnabled,

  /// Controls how the read-write server is used in the query pool. If this value is set to `All` then read-write servers are also used for queries. Otherwise with `ReadOnly` these servers do not participate in query operations. Defaults to `All`.
  final pulumi.Input<String?>? querypoolConnectionMode,

  /// The name of the Resource Group in which the Analysis Services Server should be exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The full name of the Analysis Services Server.
  final pulumi.Input<String?>? serverFullName,

  /// SKU for the Analysis Services Server. Possible values are: `D1`, `B1`, `B2`, `S0`, `S1`, `S2`, `S4`, `S8`, `S9`, `S8v2` and `S9v2`.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsers': ?adminUsers,
      'backupBlobContainerUri': ?backupBlobContainerUri,
      'ipv4FirewallRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerIpv4FirewallRule>,
            List<Map<String, dynamic>>
          >(
            ipv4FirewallRules,
            (value) =>
                pulumi.Input.encodeList<
                  ServerIpv4FirewallRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'powerBiServiceEnabled': ?powerBiServiceEnabled,
      'querypoolConnectionMode': ?querypoolConnectionMode,
      'resourceGroupName': ?resourceGroupName,
      'serverFullName': ?serverFullName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsers: pulumi.decodeOptionalInput(
        map['adminUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupBlobContainerUri: pulumi.decodeOptionalInput(
        map['backupBlobContainerUri'],
        pulumi.decodeString,
      ),
      ipv4FirewallRules: pulumi.decodeOptionalInput(
        map['ipv4FirewallRules'],
        (value) =>
            pulumi.decodeObjectList(value, ServerIpv4FirewallRule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      powerBiServiceEnabled: pulumi.decodeOptionalInput(
        map['powerBiServiceEnabled'],
        pulumi.decodeBool,
      ),
      querypoolConnectionMode: pulumi.decodeOptionalInput(
        map['querypoolConnectionMode'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverFullName: pulumi.decodeOptionalInput(
        map['serverFullName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
