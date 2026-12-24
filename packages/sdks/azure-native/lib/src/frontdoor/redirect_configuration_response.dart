// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes Redirect Route.
class const RedirectConfigurationResponse({
  /// Fragment to add to the redirect URL. Fragment is the part of the URL that comes after #. Do not include the #.
  final pulumi.Input<String?>? customFragment,

  /// Host to redirect. Leave empty to use the incoming host as the destination host.
  final pulumi.Input<String?>? customHost,

  /// The full path to redirect. Path cannot be empty and must start with /. Leave empty to use the incoming path as destination path.
  final pulumi.Input<String?>? customPath,

  /// The set of query strings to be placed in the redirect URL. Setting this value would replace any existing query string; leave empty to preserve the incoming query string. Query string must be in &lt;key&gt;=&lt;value&gt; format. The first ? and & will be added automatically so do not include them in the front, but do separate multiple query strings with &.
  final pulumi.Input<String?>? customQueryString,

  /// Expected value is '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration'.
  required final pulumi.Input<String> odataType,

  /// The protocol of the destination to where the traffic is redirected
  final pulumi.Input<String?>? redirectProtocol,

  /// The redirect type the rule will use when redirecting traffic.
  final pulumi.Input<String?>? redirectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFragment': ?customFragment,
      'customHost': ?customHost,
      'customPath': ?customPath,
      'customQueryString': ?customQueryString,
      'odataType': odataType,
      'redirectProtocol': ?redirectProtocol,
      'redirectType': ?redirectType,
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
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
      redirectProtocol: pulumi.decodeOptionalInput(
        map['redirectProtocol'],
        pulumi.decodeString,
      ),
      redirectType: pulumi.decodeOptionalInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
    );
  }
}
