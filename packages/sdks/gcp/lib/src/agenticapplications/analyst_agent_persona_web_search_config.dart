// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaWebSearchConfig({
  /// Whether web search grounding is disabled for the analyst agent.
  /// Defaults to false if not specified (i.e. web search grounding is enabled).
  final pulumi.Input<bool?>? disabled,

  /// List of domains to be excluded from Google Search / Enterprise Web Search
  /// grounding.
  final pulumi.Input<List<String>?>? excludedDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'excludedDomains': ?excludedDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      excludedDomains: pulumi.decodeOptionalInput(
        map['excludedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
