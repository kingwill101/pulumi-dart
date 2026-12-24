// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies current state of tabs.
class const TabStateResponse({
  /// Current tab.
  final pulumi.Input<String?>? currentTab,

  /// visited tabs.
  final pulumi.Input<List<String>?>? visitedTabs,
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
        pulumi.decodeString,
      ),
      visitedTabs: pulumi.decodeOptionalInput(
        map['visitedTabs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
