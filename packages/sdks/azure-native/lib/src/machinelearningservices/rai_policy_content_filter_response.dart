// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure OpenAI Content Filter.
class const RaiPolicyContentFilterResponse({
  /// Level at which content is filtered.
  final pulumi.Input<String?>? allowedContentLevel,

  /// If blocking would occur.
  final pulumi.Input<bool?>? blocking,

  /// If the ContentFilter is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Name of ContentFilter.
  final pulumi.Input<String?>? name,

  /// Content source to apply the Content Filters.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedContentLevel': ?allowedContentLevel,
      'blocking': ?blocking,
      'enabled': ?enabled,
      'name': ?name,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedContentLevel: pulumi.decodeOptionalInput(
        map['allowedContentLevel'],
        pulumi.decodeString,
      ),
      blocking: pulumi.decodeOptionalInput(map['blocking'], pulumi.decodeBool),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
