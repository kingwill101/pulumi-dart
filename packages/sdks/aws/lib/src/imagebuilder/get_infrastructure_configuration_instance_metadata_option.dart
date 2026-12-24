// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInfrastructureConfigurationInstanceMetadataOption({
  /// Number of hops that an instance can traverse to reach its destonation.
  required final pulumi.Input<int> httpPutResponseHopLimit,

  /// Whether a signed token is required for instance metadata retrieval requests.
  required final pulumi.Input<String> httpTokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpPutResponseHopLimit': httpPutResponseHopLimit,
      'httpTokens': httpTokens,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpPutResponseHopLimit: pulumi.decodeInput(
        map['httpPutResponseHopLimit'],
        pulumi.decodeInt,
      ),
      httpTokens: pulumi.decodeInput(map['httpTokens'], pulumi.decodeString),
    );
  }
}
