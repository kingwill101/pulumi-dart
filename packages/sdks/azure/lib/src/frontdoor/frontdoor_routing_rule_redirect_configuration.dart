// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRoutingRuleRedirectConfiguration({
  /// The destination fragment in the portion of URL after '#'. Set this to add a fragment to the redirect URL.
  final pulumi.Input<String?>? customFragment,

  /// Set this to change the URL for the redirection.
  final pulumi.Input<String?>? customHost,

  /// The path to retain as per the incoming request, or update in the URL for the redirection.
  final pulumi.Input<String?>? customPath,

  /// Replace any existing query string from the incoming request URL.
  final pulumi.Input<String?>? customQueryString,

  /// Protocol to use when redirecting. Valid options are `HttpOnly`, `HttpsOnly`, or `MatchRequest`.
  required final pulumi.Input<String> redirectProtocol,

  /// Status code for the redirect. Valida options are `Moved`, `Found`, `TemporaryRedirect`, `PermanentRedirect`.
  required final pulumi.Input<String> redirectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFragment': ?customFragment,
      'customHost': ?customHost,
      'customPath': ?customPath,
      'customQueryString': ?customQueryString,
      'redirectProtocol': redirectProtocol,
      'redirectType': redirectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFragment: pulumi.decodeOptionalInput(
        map['customFragment'],
        pulumi.decodeString,
      ),
      customHost: pulumi.decodeOptionalInput(
        map['customHost'],
        pulumi.decodeString,
      ),
      customPath: pulumi.decodeOptionalInput(
        map['customPath'],
        pulumi.decodeString,
      ),
      customQueryString: pulumi.decodeOptionalInput(
        map['customQueryString'],
        pulumi.decodeString,
      ),
      redirectProtocol: pulumi.decodeInput(
        map['redirectProtocol'],
        pulumi.decodeString,
      ),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
    );
  }
}
