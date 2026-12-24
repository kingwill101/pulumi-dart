// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_match.dart';

/// Rules for detecting and blocking specific text patterns. If a file contains a text pattern that is part of the configured deny list, the file will be denied.
class const TextMatchingRuleset({
  /// A list of text patterns to block, each with matching rules and case sensitivity options.
  final pulumi.Input<List<TextMatch>?>? deny,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deny':
          ?pulumi.Input.mapOptionalInputValue<
            List<TextMatch>,
            List<Map<String, dynamic>>
          >(
            deny,
            (value) => pulumi.Input.encodeList<TextMatch, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deny: pulumi.decodeOptionalInput(
        map['deny'],
        (value) => pulumi.decodeObjectList(value, TextMatch.fromMap),
      ),
    );
  }
}
