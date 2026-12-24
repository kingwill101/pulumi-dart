// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardDashboardPublishOptionsSheetControlsOption({
  /// Visibility state. Possibles values: EXPANDED, COLLAPSED.
  final pulumi.Input<String?>? visibilityState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'visibilityState': ?visibilityState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      visibilityState: pulumi.decodeOptionalInput(
        map['visibilityState'],
        pulumi.decodeString,
      ),
    );
  }
}
