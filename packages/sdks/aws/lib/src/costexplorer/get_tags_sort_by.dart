// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTagsSortBy({
  /// Key used to sort the data. Valid values are: `BlendedCost`, `UnblendedCost`, `AmortizedCost`, `NetAmortizedCost`, `NetUnblendedCost`, `UsageQuantity`, `NormalizedUsageAmount`. The equivalent uppercase values (for example, `BLENDED_COST`) are also accepted.
  final pulumi.Input<String?>? key,

  /// order that's used to sort the data. Valid values are: `ASCENDING`,  `DESCENDING`.
  final pulumi.Input<String?>? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'sortOrder': ?sortOrder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptionalInput(
        map['sortOrder'],
        pulumi.decodeString,
      ),
    );
  }
}
