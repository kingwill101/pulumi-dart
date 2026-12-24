// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class representing the details of the solution.
class const SolutionDetailsResponse({
  /// Gets or sets the count of assessments reported by the solution.
  final pulumi.Input<int?>? assessmentCount,

  /// Gets or sets the extended details reported by the solution.
  final pulumi.Input<Map<String, String>?>? extendedDetails,

  /// Gets or sets the count of groups reported by the solution.
  final pulumi.Input<int?>? groupCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentCount': ?assessmentCount,
      'extendedDetails': ?extendedDetails,
      'groupCount': ?groupCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentCount: pulumi.decodeOptionalInput(
        map['assessmentCount'],
        pulumi.decodeInt,
      ),
      extendedDetails: pulumi.decodeOptionalInput(
        map['extendedDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      groupCount: pulumi.decodeOptionalInput(
        map['groupCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
