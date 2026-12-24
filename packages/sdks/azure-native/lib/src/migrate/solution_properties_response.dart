import 'package:pulumi/pulumi.dart' as pulumi;

import 'databases_solution_summary_response.dart';
import 'servers_solution_summary_response.dart';
import 'solution_details_response.dart';

/// Class for solution properties.
class const SolutionPropertiesResponse({
  /// Gets or sets the cleanup state of the solution.
  final pulumi.Input<String?>? cleanupState,

  /// Gets or sets the details of the solution.
  final pulumi.Input<SolutionDetailsResponse?>? details,

  /// Gets or sets the goal of the solution.
  final pulumi.Input<String?>? goal,

  /// Gets or sets the purpose of the solution.
  final pulumi.Input<String?>? purpose,

  /// Gets or sets the current status of the solution.
  final pulumi.Input<String?>? status,

  /// Gets or sets the summary of the solution.
  final pulumi.Input<dynamic>? summary,

  /// Gets or sets the tool being used in the solution.
  final pulumi.Input<String?>? tool,
}) {
  /// Typed view of [summary].
  pulumi.Output<SolutionPropertiesResponseSummaryUnion?>? get summaryValue =>
      switch (summary) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SolutionPropertiesResponseSummaryUnion?>(
            input,
            (value) => value == null
                ? null
                : SolutionPropertiesResponseSummaryUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupState': ?cleanupState,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionDetailsResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'goal': ?goal,
      'purpose': ?purpose,
      'status': ?status,
      'summary': ?summary,
      'tool': ?tool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupState: pulumi.decodeOptionalInput(
        map['cleanupState'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        SolutionDetailsResponse.fromMap,
      ),
      goal: pulumi.decodeOptionalInput(map['goal'], pulumi.decodeString),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      summary: pulumi.decodeOptionalInput(map['summary'], (value) => value),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class SolutionPropertiesResponseSummaryUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SolutionPropertiesResponseSummaryUnion item => item,
    DatabasesSolutionSummaryResponse item =>
      SolutionPropertiesResponseSummaryUnionAsDatabasesSolutionSummaryResponse(
        item,
      ),
    ServersSolutionSummaryResponse item =>
      SolutionPropertiesResponseSummaryUnionAsServersSolutionSummaryResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SolutionPropertiesResponseSummaryUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SolutionPropertiesResponseSummaryUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'Databases' =>
      SolutionPropertiesResponseSummaryUnionAsDatabasesSolutionSummaryResponse(
        DatabasesSolutionSummaryResponse.fromMap(map),
      ),
    'Servers' =>
      SolutionPropertiesResponseSummaryUnionAsServersSolutionSummaryResponse(
        ServersSolutionSummaryResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SolutionPropertiesResponseSummaryUnion discriminator',
    ),
  };
}

final class const SolutionPropertiesResponseSummaryUnionAsDatabasesSolutionSummaryResponse(
  final DatabasesSolutionSummaryResponse value,
) extends SolutionPropertiesResponseSummaryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'Databases',
    ...value.toMap(),
  };
}

final class const SolutionPropertiesResponseSummaryUnionAsServersSolutionSummaryResponse(
  final ServersSolutionSummaryResponse value,
) extends SolutionPropertiesResponseSummaryUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'Servers', ...value.toMap()};
}
