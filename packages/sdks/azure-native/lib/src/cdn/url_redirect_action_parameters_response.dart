// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for the url redirect action.
class const UrlRedirectActionParametersResponse({
  /// Fragment to add to the redirect URL. Fragment is the part of the URL that comes after #. Do not include the #.
  final pulumi.Input<String?>? customFragment,

  /// Host to redirect. Leave empty to use the incoming host as the destination host.
  final pulumi.Input<String?>? customHostname,

  /// The full path to redirect. Path cannot be empty and must start with /. Leave empty to use the incoming path as destination path.
  final pulumi.Input<String?>? customPath,

  /// The set of query strings to be placed in the redirect URL. Setting this value would replace any existing query string; leave empty to preserve the incoming query string. Query string must be in &lt;key&gt;=&lt;value&gt; format. ? and & will be added automatically so do not include them.
  final pulumi.Input<String?>? customQueryString,

  /// Protocol to use for the redirect. The default value is MatchRequest
  final pulumi.Input<String?>? destinationProtocol,

  /// The redirect type the rule will use when redirecting traffic.
  required final pulumi.Input<String> redirectType,

  /// Expected value is 'DeliveryRuleUrlRedirectActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFragment': ?customFragment,
      'customHostname': ?customHostname,
      'customPath': ?customPath,
      'customQueryString': ?customQueryString,
      'destinationProtocol': ?destinationProtocol,
      'redirectType': redirectType,
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFragment: pulumi.decodeOptionalInput(
        map['customFragment'],
        pulumi.decodeString,
      ),
      customHostname: pulumi.decodeOptionalInput(
        map['customHostname'],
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
      destinationProtocol: pulumi.decodeOptionalInput(
        map['destinationProtocol'],
        pulumi.decodeString,
      ),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
