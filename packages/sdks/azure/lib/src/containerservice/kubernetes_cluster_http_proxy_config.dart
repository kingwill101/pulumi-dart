// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterHttpProxyConfig({
  /// The proxy address to be used when communicating over HTTP.
  final pulumi.Input<String?>? httpProxy,

  /// The proxy address to be used when communicating over HTTPS.
  final pulumi.Input<String?>? httpsProxy,

  /// The list of domains that will not use the proxy for communication.
  ///
  /// &gt; **Note:** If you specify the `default_node_pool[0].vnet_subnet_id`, be sure to include the Subnet CIDR in the `noProxy` list.
  ///
  /// &gt; **Note:** You may wish to use Terraform's `ignoreChanges` functionality to ignore the changes to this field.
  final pulumi.Input<List<String>?>? noProxies,

  /// The base64 encoded alternative CA certificate content in PEM format.
  final pulumi.Input<String?>? trustedCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpProxy': ?httpProxy,
      'httpsProxy': ?httpsProxy,
      'noProxies': ?noProxies,
      'trustedCa': ?trustedCa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpProxy: pulumi.decodeOptionalInput(
        map['httpProxy'],
        pulumi.decodeString,
      ),
      httpsProxy: pulumi.decodeOptionalInput(
        map['httpsProxy'],
        pulumi.decodeString,
      ),
      noProxies: pulumi.decodeOptionalInput(
        map['noProxies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedCa: pulumi.decodeOptionalInput(
        map['trustedCa'],
        pulumi.decodeString,
      ),
    );
  }
}
