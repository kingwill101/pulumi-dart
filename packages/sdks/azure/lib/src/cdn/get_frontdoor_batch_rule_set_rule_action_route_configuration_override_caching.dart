// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleActionRouteConfigurationOverrideCaching({
  /// The cache behaviour applied to this action.
  required final pulumi.Input<String> behaviour,

  /// Whether compression is enabled.
  required final pulumi.Input<bool> compressionEnabled,

  /// The cache duration applied to this action.
  required final pulumi.Input<String> duration,

  /// The query string caching behaviour applied to this action.
  required final pulumi.Input<String> queryStringBehaviour,

  /// The query string parameters associated with this action.
  required final pulumi.Input<List<String>> queryStringParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behaviour': behaviour,
      'compressionEnabled': compressionEnabled,
      'duration': duration,
      'queryStringBehaviour': queryStringBehaviour,
      'queryStringParameters': queryStringParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviour: pulumi.decodeInput(map['behaviour'], pulumi.decodeString),
      compressionEnabled: pulumi.decodeInput(
        map['compressionEnabled'],
        pulumi.decodeBool,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      queryStringBehaviour: pulumi.decodeInput(
        map['queryStringBehaviour'],
        pulumi.decodeString,
      ),
      queryStringParameters: pulumi.decodeInput(
        map['queryStringParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
