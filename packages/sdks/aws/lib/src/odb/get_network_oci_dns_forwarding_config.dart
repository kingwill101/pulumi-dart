// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkOciDnsForwardingConfig({
  /// Domain name for which the DNS queries are forwarded.
  required final pulumi.Input<String> domainName,

  /// IP address of the OCI DNS listener.
  required final pulumi.Input<String> ociDnsListenerIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ociDnsListenerIp': ociDnsListenerIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      ociDnsListenerIp: pulumi.decodeInput(
        map['ociDnsListenerIp'],
        pulumi.decodeString,
      ),
    );
  }
}
