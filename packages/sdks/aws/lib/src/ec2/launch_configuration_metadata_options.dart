// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchConfigurationMetadataOptions({
  /// The state of the metadata service: `enabled`, `disabled`.
  final pulumi.Input<String?>? httpEndpoint,

  /// The desired HTTP PUT response hop limit for instance metadata requests.
  final pulumi.Input<int?>? httpPutResponseHopLimit,

  /// If session tokens are required: `optional`, `required`.
  final pulumi.Input<String?>? httpTokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEndpoint': ?httpEndpoint,
      'httpPutResponseHopLimit': ?httpPutResponseHopLimit,
      'httpTokens': ?httpTokens,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEndpoint: pulumi.decodeOptionalInput(
        map['httpEndpoint'],
        pulumi.decodeString,
      ),
      httpPutResponseHopLimit: pulumi.decodeOptionalInput(
        map['httpPutResponseHopLimit'],
        pulumi.decodeInt,
      ),
      httpTokens: pulumi.decodeOptionalInput(
        map['httpTokens'],
        pulumi.decodeString,
      ),
    );
  }
}
