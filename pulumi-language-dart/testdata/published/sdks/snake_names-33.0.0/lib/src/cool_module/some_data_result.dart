import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry.dart';

/// Result data returned by someData.
class const SomeDataResult({final List<Map<String, Entry>>? nestedOutput}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nested_output': ?switch (nestedOutput) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            Map<String, Entry>,
            Map<String, Map<String, dynamic>>
          >(
            guardedValue,
            (value) =>
                pulumi.Input.encodeMapValues<Entry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nestedOutput: pulumi.decodeOptional(
        map['nested_output'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeObjectMap(value, Entry.fromMap),
        ),
      ),
    );
  }
}
