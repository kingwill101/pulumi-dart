// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies current state of tabs.
class const TabState({
  /// Current tab.
  final pulumi.Input<dynamic>? currentTab,

  /// visited tabs.
  final pulumi.Input<List<dynamic>?>? visitedTabs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentTab': ?currentTab,
      'visitedTabs': ?visitedTabs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentTab: pulumi.decodeOptionalInput(
        map['currentTab'],
        (value) => value,
      ),
      visitedTabs: pulumi.decodeOptionalInput(
        map['visitedTabs'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
