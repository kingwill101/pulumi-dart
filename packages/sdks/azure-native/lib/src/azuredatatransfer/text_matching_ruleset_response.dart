// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_match_response.dart';

/// Rules for detecting and blocking specific text patterns. If a file contains a text pattern that is part of the configured deny list, the file will be denied.
class const TextMatchingRulesetResponse({
  /// A list of text patterns to block, each with matching rules and case sensitivity options.
  final pulumi.Input<List<TextMatchResponse>?>? deny,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deny':
          ?pulumi.Input.mapOptionalInputValue<
            List<TextMatchResponse>,
            List<Map<String, dynamic>>
          >(
            deny,
            (value) =>
                pulumi.Input.encodeList<
                  TextMatchResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deny: pulumi.decodeOptionalInput(
        map['deny'],
        (value) => pulumi.decodeObjectList(value, TextMatchResponse.fromMap),
      ),
    );
  }
}
