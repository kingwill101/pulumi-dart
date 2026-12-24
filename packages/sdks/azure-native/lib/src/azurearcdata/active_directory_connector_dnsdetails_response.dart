// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS server details
class ActiveDirectoryConnectorDNSDetailsResponse {
  /// DNS domain name for which DNS lookups should be forwarded to the Active Directory DNS servers.
  final pulumi.Input<String?>? domainName;

  /// List of Active Directory DNS server IP addresses.
  final pulumi.Input<List<String>> nameserverIPAddresses;

  /// Flag indicating whether to prefer Kubernetes DNS server response over AD DNS server response for IP address lookups.
  final pulumi.Input<bool?>? preferK8sDnsForPtrLookups;

  /// Replica count for DNS proxy service. Default value is 1.
  final pulumi.Input<double?>? replicas;

  /// Creates a new [ActiveDirectoryConnectorDNSDetailsResponse].
  /// [domainName] DNS domain name for which DNS lookups should be forwarded to the Active Directory DNS servers.
  /// [nameserverIPAddresses] List of Active Directory DNS server IP addresses.
  /// [preferK8sDnsForPtrLookups] Flag indicating whether to prefer Kubernetes DNS server response over AD DNS server response for IP address lookups.
  /// [replicas] Replica count for DNS proxy service. Default value is 1.
  new({
    this.domainName,
    required this.nameserverIPAddresses,
    pulumi.Input<bool?>? preferK8sDnsForPtrLookups,
    pulumi.Input<double?>? replicas,
  }) : preferK8sDnsForPtrLookups =
           preferK8sDnsForPtrLookups ?? pulumi.Input.fromValue(true),
       replicas = replicas ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'nameserverIPAddresses': nameserverIPAddresses,
      'preferK8sDnsForPtrLookups': ?preferK8sDnsForPtrLookups,
      'replicas': ?replicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      nameserverIPAddresses: pulumi.decodeInput(
        map['nameserverIPAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferK8sDnsForPtrLookups: pulumi.decodeOptionalInput(
        map['preferK8sDnsForPtrLookups'],
        pulumi.decodeBool,
      ),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        pulumi.decodeNumber,
      ),
    );
  }
}
