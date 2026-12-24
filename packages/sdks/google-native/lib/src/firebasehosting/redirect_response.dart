// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A [`Redirect`](https://firebase.google.com/docs/hosting/full-config#redirects) specifies a URL pattern that, if matched to the request URL path, triggers Hosting to respond with a redirect to the specified destination path.
class const RedirectResponse({
  /// The user-supplied [glob](https://firebase.google.com/docs/hosting/full-config#glob_pattern_matching) to match against the request URL path.
  required final pulumi.Input<String> glob,

  /// The value to put in the HTTP location header of the response. The location can contain capture group values from the pattern using a `:` prefix to identify the segment and an optional `*` to capture the rest of the URL. For example: "glob": "/:capture*", "statusCode": 301, "location": "https://example.com/foo/:capture"
  required final pulumi.Input<String> location,

  /// The user-supplied RE2 regular expression to match against the request URL path.
  required final pulumi.Input<String> regex,

  /// The status HTTP code to return in the response. It must be a valid 3xx status code.
  required final pulumi.Input<int> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glob': glob,
      'location': location,
      'regex': regex,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glob: pulumi.decodeInput(map['glob'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}
