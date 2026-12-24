// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGlobalDeliveryRuleUrlRedirectAction({
  /// Specifies the fragment part of the URL. This value must not start with a `#`.
  final pulumi.Input<String?>? fragment,

  /// Specifies the hostname part of the URL.
  final pulumi.Input<String?>? hostname,

  /// Specifies the path part of the URL. This value must begin with a `/`.
  final pulumi.Input<String?>? path,

  /// Specifies the protocol part of the URL. Valid values are `MatchRequest`, `Http` and `Https`. Defaults to `MatchRequest`.
  final pulumi.Input<String?>? protocol,

  /// Specifies the query string part of the URL. This value must not start with a `?` or `&` and must be in `&lt;key&gt;=&lt;value&gt;` format separated by `&`.
  final pulumi.Input<String?>? queryString,

  /// Type of the redirect. Valid values are `Found`, `Moved`, `PermanentRedirect` and `TemporaryRedirect`.
  required final pulumi.Input<String> redirectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fragment': ?fragment,
      'hostname': ?hostname,
      'path': ?path,
      'protocol': ?protocol,
      'queryString': ?queryString,
      'redirectType': redirectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fragment: pulumi.decodeOptionalInput(
        map['fragment'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
    );
  }
}
