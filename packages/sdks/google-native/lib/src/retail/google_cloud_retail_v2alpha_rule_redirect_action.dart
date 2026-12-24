// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Redirects a shopper to a specific page. * Rule Condition: Must specify Condition.query_terms. * Action Input: Request Query * Action Result: Redirects shopper to provided uri.
class const GoogleCloudRetailV2alphaRuleRedirectAction({
  /// URL must have length equal or less than 2000 characters.
  final pulumi.Input<String?>? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectUri': ?redirectUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectUri: pulumi.decodeOptionalInput(
        map['redirectUri'],
        pulumi.decodeString,
      ),
    );
  }
}
