// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentTemplateTargetFilter({
  /// Attribute path for the filter.
  required final pulumi.Input<String> path,

  /// Set of attribute values for the filter.
  ///
  /// &gt; **NOTE:** Values specified in a `filter` are joined with an `OR` clause, while values across multiple `filter` blocks are joined with an `AND` clause. For more information, see [Targets for AWS FIS](https://docs.aws.amazon.com/fis/latest/userguide/targets.html#target-filters).
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
