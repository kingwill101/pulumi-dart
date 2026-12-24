// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRateLimitMatchRequest({
  /// The HTTP methods to match. You can specify a subset (for example, `['POST','PUT']`) or all methods (`['_ALL_']`). This field is optional when creating a rate limit.
  required final pulumi.Input<List<String>> methods,

  /// The HTTP schemes to match. You can specify one scheme (`['HTTPS']`), both schemes (`['HTTP','HTTPS']`), or all schemes (`['_ALL_']`). This field is optional.
  required final pulumi.Input<List<String>> schemes,

  /// The URL pattern to match, composed of a host and a path such as `example.org/path*`. Normalization is applied before the pattern is matched. `*` wildcards are expanded to match applicable traffic. Query strings are not matched. Set the value to `*` to match all traffic to your zone.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methods': methods,
      'schemes': schemes,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schemes: pulumi.decodeInput(
        map['schemes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
