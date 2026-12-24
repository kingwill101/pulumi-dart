// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
