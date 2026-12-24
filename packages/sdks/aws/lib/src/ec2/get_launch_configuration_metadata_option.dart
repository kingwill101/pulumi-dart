// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchConfigurationMetadataOption({
  /// State of the metadata service: `enabled`, `disabled`.
  required final pulumi.Input<String> httpEndpoint,

  /// The desired HTTP PUT response hop limit for instance metadata requests.
  required final pulumi.Input<int> httpPutResponseHopLimit,

  /// If session tokens are required: `optional`, `required`.
  required final pulumi.Input<String> httpTokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEndpoint': httpEndpoint,
      'httpPutResponseHopLimit': httpPutResponseHopLimit,
      'httpTokens': httpTokens,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEndpoint: pulumi.decodeInput(
        map['httpEndpoint'],
        pulumi.decodeString,
      ),
      httpPutResponseHopLimit: pulumi.decodeInput(
        map['httpPutResponseHopLimit'],
        pulumi.decodeInt,
      ),
      httpTokens: pulumi.decodeInput(map['httpTokens'], pulumi.decodeString),
    );
  }
}
