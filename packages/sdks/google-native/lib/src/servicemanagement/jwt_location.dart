// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a location to extract JWT from an API request.
class const JwtLocation({
  /// Specifies cookie name to extract JWT token.
  final pulumi.Input<String?>? cookie,

  /// Specifies HTTP header name to extract JWT token.
  final pulumi.Input<String?>? header,

  /// Specifies URL query parameter name to extract JWT token.
  final pulumi.Input<String?>? query,

  /// The value prefix. The value format is "value_prefix{token}" Only applies to "in" header type. Must be empty for "in" query type. If not empty, the header value has to match (case sensitive) this prefix. If not matched, JWT will not be extracted. If matched, JWT will be extracted after the prefix is removed. For example, for "Authorization: Bearer {JWT}", value_prefix="Bearer " with a space at the end.
  final pulumi.Input<String?>? valuePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookie': ?cookie,
      'header': ?header,
      'query': ?query,
      'valuePrefix': ?valuePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookie: pulumi.decodeOptionalInput(map['cookie'], pulumi.decodeString),
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      valuePrefix: pulumi.decodeOptionalInput(
        map['valuePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
