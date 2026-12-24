// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionSubjectFilter({
  /// Specifies if `subjectBeginsWith` and `subjectEndsWith` case sensitive. This value
  final pulumi.Input<bool?>? caseSensitive,

  /// A string to filter events for an event subscription based on a resource path prefix.
  final pulumi.Input<String?>? subjectBeginsWith,

  /// A string to filter events for an event subscription based on a resource path suffix.
  final pulumi.Input<String?>? subjectEndsWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'subjectBeginsWith': ?subjectBeginsWith,
      'subjectEndsWith': ?subjectEndsWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      subjectBeginsWith: pulumi.decodeOptionalInput(
        map['subjectBeginsWith'],
        pulumi.decodeString,
      ),
      subjectEndsWith: pulumi.decodeOptionalInput(
        map['subjectEndsWith'],
        pulumi.decodeString,
      ),
    );
  }
}
