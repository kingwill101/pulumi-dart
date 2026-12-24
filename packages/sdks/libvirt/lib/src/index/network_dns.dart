// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_dns_forwarder.dart';
import 'network_dns_host.dart';
import 'network_dns_sr_v.dart';
import 'network_dns_tx_t.dart';

class const NetworkDns({
  /// Sets whether DNS features are enabled for the network, allowing the network to resolve domain names.
  final pulumi.Input<String?>? enable,

  /// Configures the option to forward plain names in DNS resolution, affecting how traffic is managed for unqualified names.
  final pulumi.Input<String?>? forwardPlainNames,

  /// Specifies the DNS forwarders for the network, indicating external servers that handle DNS queries.
  final pulumi.Input<List<NetworkDnsForwarder>?>? forwarders,

  /// Defines the host settings for DNS within the virtual network, controlling how local hostnames are resolved.
  final pulumi.Input<List<NetworkDnsHost>?>? hosts,

  /// Configures the SRV records for the DNS entries.
  final pulumi.Input<List<NetworkDnsSrV>?>? srVs,

  /// Configures TXT records for DNS entries.
  final pulumi.Input<List<NetworkDnsTxT>?>? txTs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'forwardPlainNames': ?forwardPlainNames,
      'forwarders':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsForwarder>,
            List<Map<String, dynamic>>
          >(
            forwarders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkDnsForwarder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<NetworkDnsHost, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'srVs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsSrV>,
            List<Map<String, dynamic>>
          >(
            srVs,
            (value) =>
                pulumi.Input.encodeList<NetworkDnsSrV, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'txTs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsTxT>,
            List<Map<String, dynamic>>
          >(
            txTs,
            (value) =>
                pulumi.Input.encodeList<NetworkDnsTxT, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeString),
      forwardPlainNames: pulumi.decodeOptionalInput(
        map['forwardPlainNames'],
        pulumi.decodeString,
      ),
      forwarders: pulumi.decodeOptionalInput(
        map['forwarders'],
        (value) => pulumi.decodeObjectList(value, NetworkDnsForwarder.fromMap),
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(value, NetworkDnsHost.fromMap),
      ),
      srVs: pulumi.decodeOptionalInput(
        map['srVs'],
        (value) => pulumi.decodeObjectList(value, NetworkDnsSrV.fromMap),
      ),
      txTs: pulumi.decodeOptionalInput(
        map['txTs'],
        (value) => pulumi.decodeObjectList(value, NetworkDnsTxT.fromMap),
      ),
    );
  }
}
