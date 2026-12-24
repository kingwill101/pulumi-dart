// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_paths_summary_constraint_summary.dart';

class const GetLaunchPathsSummary({
  /// Block for constraints on the portfolio-product relationship. See details below.
  required final pulumi.Input<List<GetLaunchPathsSummaryConstraintSummary>>
  constraintSummaries,

  /// Name of the portfolio to which the path was assigned.
  required final pulumi.Input<String> name,

  /// Identifier of the product path.
  required final pulumi.Input<String> pathId,

  /// Tags associated with this product path.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraintSummaries':
          pulumi.Input.mapInputValue<
            List<GetLaunchPathsSummaryConstraintSummary>,
            List<Map<String, dynamic>>
          >(
            constraintSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchPathsSummaryConstraintSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'pathId': pathId,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraintSummaries: pulumi.decodeInput(
        map['constraintSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchPathsSummaryConstraintSummary.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pathId: pulumi.decodeInput(map['pathId'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
