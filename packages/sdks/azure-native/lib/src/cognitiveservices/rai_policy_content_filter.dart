// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure OpenAI Content Filter.
class const RaiPolicyContentFilter({
  /// The action types to apply to the content filters
  final pulumi.Input<dynamic>? action,

  /// If blocking would occur.
  final pulumi.Input<bool?>? blocking,

  /// If the ContentFilter is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Name of ContentFilter.
  final pulumi.Input<String?>? name,

  /// Level at which content is filtered.
  final pulumi.Input<dynamic>? severityThreshold,

  /// Content source to apply the Content Filters.
  final pulumi.Input<dynamic>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'blocking': ?blocking,
      'enabled': ?enabled,
      'name': ?name,
      'severityThreshold': ?severityThreshold,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      blocking: pulumi.decodeOptionalInput(map['blocking'], pulumi.decodeBool),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      severityThreshold: pulumi.decodeOptionalInput(
        map['severityThreshold'],
        (value) => value,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
    );
  }
}
