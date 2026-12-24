// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A starting intent specified by an action, uri, and categories.
class const StartActivityIntentResponse({
  /// Action name. Required for START_ACTIVITY.
  required final pulumi.Input<String> action,

  /// Intent categories to set on the intent.
  required final pulumi.Input<List<String>> categories,

  /// URI for the action.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'categories': categories,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
