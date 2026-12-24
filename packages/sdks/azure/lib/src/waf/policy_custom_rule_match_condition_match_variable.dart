// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyCustomRuleMatchConditionMatchVariable({
  /// Describes field of the matchVariable collection
  final pulumi.Input<String?>? selector,

  /// The name of the Match Variable. Possible values are `RemoteAddr`, `RequestMethod`, `QueryString`, `PostArgs`, `RequestUri`, `RequestHeaders`, `RequestBody` and `RequestCookies`.
  required final pulumi.Input<String> variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selector': ?selector,
      'variableName': variableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      variableName: pulumi.decodeInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
