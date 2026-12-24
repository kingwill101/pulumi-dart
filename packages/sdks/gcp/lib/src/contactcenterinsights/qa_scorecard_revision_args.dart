// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contactcenterinsights_qa_scorecard_revision_qa_scorecard_revision_args_doc}
/// The set of arguments for QaScorecardRevision.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_qa_scorecard_revision_qa_scorecard_revision_args_doc}
class const QaScorecardRevisionArgs({
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> qaScorecard,

  /// A unique ID for the new QaScorecardRevision. This ID will become the final
  /// component of the QaScorecardRevision's resource name.
  /// If no ID is specified this resource will get the latest revision on the given scorecard.
  final pulumi.Input<String?>? qaScorecardRevisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'qaScorecard': qaScorecard,
      'qaScorecardRevisionId': ?qaScorecardRevisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      qaScorecard: pulumi.decodeInput(map['qaScorecard'], pulumi.decodeString),
      qaScorecardRevisionId: pulumi.decodeOptionalInput(
        map['qaScorecardRevisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
