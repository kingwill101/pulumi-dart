// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The hidden property paths.
class const LoggingRuleHiddenPropertyPathsResponse({
  /// The hidden paths on request.
  final pulumi.Input<List<String>?>? hiddenPathsOnRequest,

  /// The hidden paths on response.
  final pulumi.Input<List<String>?>? hiddenPathsOnResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hiddenPathsOnRequest': ?hiddenPathsOnRequest,
      'hiddenPathsOnResponse': ?hiddenPathsOnResponse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hiddenPathsOnRequest: pulumi.decodeOptionalInput(
        map['hiddenPathsOnRequest'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hiddenPathsOnResponse: pulumi.decodeOptionalInput(
        map['hiddenPathsOnResponse'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
