// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGroupCostManagementViewPivot({
  /// The name of the column which should be used for this sub-view in the Cost Analysis UI.
  required final pulumi.Input<String> name,

  /// The data type to show in this sub-view. Possible values are `Dimension` and `TagKey`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
