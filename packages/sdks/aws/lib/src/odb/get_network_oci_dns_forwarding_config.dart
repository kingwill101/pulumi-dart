// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetNetworkOciDnsForwardingConfig {
  /// Domain name for which the DNS queries are forwarded.
  final pulumi.Input<String> domainName;
  /// IP address of the OCI DNS listener.
  final pulumi.Input<String> ociDnsListenerIp;

  /// Creates a new [GetNetworkOciDnsForwardingConfig].
  /// [domainName] Domain name for which the DNS queries are forwarded.
  /// [ociDnsListenerIp] IP address of the OCI DNS listener.
  const GetNetworkOciDnsForwardingConfig({
    required this.domainName,
    required this.ociDnsListenerIp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ociDnsListenerIp': ociDnsListenerIp,
    };
  }

  factory GetNetworkOciDnsForwardingConfig.fromMap(Map<String, dynamic> map) {
    return GetNetworkOciDnsForwardingConfig(
      domainName: pulumi.Input.fromValue(map['domainName'] as String),
      ociDnsListenerIp: pulumi.Input.fromValue(map['ociDnsListenerIp'] as String),
    );
  }
}
