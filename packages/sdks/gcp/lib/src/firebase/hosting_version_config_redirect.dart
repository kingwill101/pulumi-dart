// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HostingVersionConfigRedirect({
  /// The user-supplied glob to match against the request URL path.
  final pulumi.Input<String?>? glob,

  /// The value to put in the HTTP location header of the response.
  /// The location can contain capture group values from the pattern using a : prefix to identify
  /// the segment and an optional * to capture the rest of the URL. For example:
  required final pulumi.Input<String> location,

  /// The user-supplied RE2 regular expression to match against the request URL path.
  final pulumi.Input<String?>? regex,

  /// The status HTTP code to return in the response. It must be a valid 3xx status code.
  required final pulumi.Input<int> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glob': ?glob,
      'location': location,
      'regex': ?regex,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glob: pulumi.decodeOptionalInput(map['glob'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}
