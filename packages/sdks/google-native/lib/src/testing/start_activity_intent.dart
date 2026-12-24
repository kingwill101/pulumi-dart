// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A starting intent specified by an action, uri, and categories.
class const StartActivityIntent({
  /// Action name. Required for START_ACTIVITY.
  final pulumi.Input<String?>? action,

  /// Intent categories to set on the intent.
  final pulumi.Input<List<String>?>? categories,

  /// URI for the action.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'categories': ?categories,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
