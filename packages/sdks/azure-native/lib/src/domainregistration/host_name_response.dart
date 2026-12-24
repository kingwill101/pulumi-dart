// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of a hostname derived from a domain.
class const HostNameResponse({
  /// Name of the Azure resource the hostname is assigned to. If it is assigned to a Traffic Manager then it will be the Traffic Manager name otherwise it will be the app name.
  final pulumi.Input<String?>? azureResourceName,

  /// Type of the Azure resource the hostname is assigned to.
  final pulumi.Input<String?>? azureResourceType,

  /// Type of the DNS record.
  final pulumi.Input<String?>? customHostNameDnsRecordType,

  /// Type of the hostname.
  final pulumi.Input<String?>? hostNameType,

  /// Name of the hostname.
  final pulumi.Input<String?>? name,

  /// List of apps the hostname is assigned to. This list will have more than one app only if the hostname is pointing to a Traffic Manager.
  final pulumi.Input<List<String>?>? siteNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceName': ?azureResourceName,
      'azureResourceType': ?azureResourceType,
      'customHostNameDnsRecordType': ?customHostNameDnsRecordType,
      'hostNameType': ?hostNameType,
      'name': ?name,
      'siteNames': ?siteNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceName: pulumi.decodeOptionalInput(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      azureResourceType: pulumi.decodeOptionalInput(
        map['azureResourceType'],
        pulumi.decodeString,
      ),
      customHostNameDnsRecordType: pulumi.decodeOptionalInput(
        map['customHostNameDnsRecordType'],
        pulumi.decodeString,
      ),
      hostNameType: pulumi.decodeOptionalInput(
        map['hostNameType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      siteNames: pulumi.decodeOptionalInput(
        map['siteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
