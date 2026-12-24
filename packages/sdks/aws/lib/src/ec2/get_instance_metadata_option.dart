// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMetadataOption({
  /// State of the metadata service: `enabled`, `disabled`.
  required final pulumi.Input<String> httpEndpoint,

  /// Whether the IPv6 endpoint for the instance metadata service is `enabled` or `disabled`
  required final pulumi.Input<String> httpProtocolIpv6,

  /// Desired HTTP PUT response hop limit for instance metadata requests.
  required final pulumi.Input<int> httpPutResponseHopLimit,

  /// If session tokens are required: `optional`, `required`.
  required final pulumi.Input<String> httpTokens,

  /// If access to instance tags is allowed from the metadata service: `enabled`, `disabled`.
  required final pulumi.Input<String> instanceMetadataTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEndpoint': httpEndpoint,
      'httpProtocolIpv6': httpProtocolIpv6,
      'httpPutResponseHopLimit': httpPutResponseHopLimit,
      'httpTokens': httpTokens,
      'instanceMetadataTags': instanceMetadataTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEndpoint: pulumi.decodeInput(
        map['httpEndpoint'],
        pulumi.decodeString,
      ),
      httpProtocolIpv6: pulumi.decodeInput(
        map['httpProtocolIpv6'],
        pulumi.decodeString,
      ),
      httpPutResponseHopLimit: pulumi.decodeInput(
        map['httpPutResponseHopLimit'],
        pulumi.decodeInt,
      ),
      httpTokens: pulumi.decodeInput(map['httpTokens'], pulumi.decodeString),
      instanceMetadataTags: pulumi.decodeInput(
        map['instanceMetadataTags'],
        pulumi.decodeString,
      ),
    );
  }
}
