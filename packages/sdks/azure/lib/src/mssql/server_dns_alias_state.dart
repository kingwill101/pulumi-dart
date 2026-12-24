// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServerDnsAlias resources.
class const ServerDnsAliasState({
  /// The fully qualified DNS record for alias.
  final pulumi.Input<String?>? dnsRecord,

  /// The ID of the mssql server. Changing this forces a new MSSQL Server DNS Alias to be created.
  final pulumi.Input<String?>? mssqlServerId,

  /// The name which should be used for this MSSQL Server DNS Alias. Changing this forces a new MSSQL Server DNS Alias to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecord': ?dnsRecord,
      'mssqlServerId': ?mssqlServerId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecord: pulumi.decodeOptionalInput(
        map['dnsRecord'],
        pulumi.decodeString,
      ),
      mssqlServerId: pulumi.decodeOptionalInput(
        map['mssqlServerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
