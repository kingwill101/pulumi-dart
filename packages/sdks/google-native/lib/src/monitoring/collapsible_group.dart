// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A widget that groups the other widgets. All widgets that are within the area spanned by the grouping widget are considered member widgets.
class const CollapsibleGroup({
  /// The collapsed state of the widget on first page load.
  final pulumi.Input<bool?>? collapsed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collapsed': ?collapsed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collapsed: pulumi.decodeOptionalInput(
        map['collapsed'],
        pulumi.decodeBool,
      ),
    );
  }
}
