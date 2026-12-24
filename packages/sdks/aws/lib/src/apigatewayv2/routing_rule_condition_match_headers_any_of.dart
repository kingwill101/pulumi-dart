// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutingRuleConditionMatchHeadersAnyOf({
  /// Case insensitive header name to be matched. The header name must be less than 40 characters and the only allowed characters are a-z, A-Z, 0-9, and the following special characters: *?-!#$%&'.^_`|~.
  required final pulumi.Input<String> header,

  /// Case sensitive header glob value to be matched against entire header value. The header glob value must be less than 128 characters and the only allowed characters are a-z, A-Z, 0-9, and the following special characters: \*?-!#$%&'.^_`|~. Wildcard matching is supported for header glob values but must be for \*prefix-match, suffix-match*, or \*infix*-match.
  required final pulumi.Input<String> valueGlob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': header, 'valueGlob': valueGlob};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      valueGlob: pulumi.decodeInput(map['valueGlob'], pulumi.decodeString),
    );
  }
}
