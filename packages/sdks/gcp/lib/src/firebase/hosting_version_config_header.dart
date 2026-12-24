// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HostingVersionConfigHeader({
  /// The user-supplied glob to match against the request URL path.
  final pulumi.Input<String?>? glob,

  /// The additional headers to add to the response. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  required final pulumi.Input<Map<String, String>> headers,

  /// The user-supplied RE2 regular expression to match against the request URL path.
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glob': ?glob,
      'headers': headers,
      'regex': ?regex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glob: pulumi.decodeOptionalInput(map['glob'], pulumi.decodeString),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
