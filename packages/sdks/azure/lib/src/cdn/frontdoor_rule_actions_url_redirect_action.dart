// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRuleActionsUrlRedirectAction({
  /// The fragment to use in the redirect. The value must be a string between `0` and `1024` characters in length, leave blank to preserve the incoming fragment. Defaults to `""`.
  final pulumi.Input<String?>? destinationFragment,

  /// The host name you want the request to be redirected to. The value must be a string between `0` and `2048` characters in length, leave blank to preserve the incoming host.
  required final pulumi.Input<String> destinationHostname,

  /// The path to use in the redirect. The value must be a string and include the leading `/`, leave blank to preserve the incoming path. Defaults to `""`.
  final pulumi.Input<String?>? destinationPath,

  /// The query string used in the redirect URL. The value must be in the &lt;key&gt;=&lt;value&gt; or &lt;key&gt;={`actionServerVariable`} format and must not include the leading `?`, leave blank to preserve the incoming query string. Maximum allowed length for this field is `2048` characters. Defaults to `""`.
  final pulumi.Input<String?>? queryString,

  /// The protocol the request will be redirected as. Possible values include `MatchRequest`, `Http` or `Https`. Defaults to `MatchRequest`.
  final pulumi.Input<String?>? redirectProtocol,

  /// The response type to return to the requestor. Possible values include `Moved`, `Found` , `TemporaryRedirect` or `PermanentRedirect`.
  required final pulumi.Input<String> redirectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFragment': ?destinationFragment,
      'destinationHostname': destinationHostname,
      'destinationPath': ?destinationPath,
      'queryString': ?queryString,
      'redirectProtocol': ?redirectProtocol,
      'redirectType': redirectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFragment: pulumi.decodeOptionalInput(
        map['destinationFragment'],
        pulumi.decodeString,
      ),
      destinationHostname: pulumi.decodeInput(
        map['destinationHostname'],
        pulumi.decodeString,
      ),
      destinationPath: pulumi.decodeOptionalInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      redirectProtocol: pulumi.decodeOptionalInput(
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
