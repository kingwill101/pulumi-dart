// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qa_scorecard_revision_snapshot.dart';

/// Input properties used for looking up and filtering QaScorecardRevision resources.
class const QaScorecardRevisionState({
  /// Alternative IDs for this revision of the scorecard, e.g., `latest`.
  final pulumi.Input<List<String>?>? alternateIds,

  /// (Output)
  /// The time at which this scorecard was created.
  final pulumi.Input<String?>? createTime,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// (Output)
  /// Identifier. The scorecard name.
  /// Format:
  /// projects/{project}/locations/{location}/qaScorecards/{qa_scorecard}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? qaScorecard,

  /// A unique ID for the new QaScorecardRevision. This ID will become the final
  /// component of the QaScorecardRevision's resource name.
  /// If no ID is specified this resource will get the latest revision on the given scorecard.
  final pulumi.Input<String?>? qaScorecardRevisionId,

  /// A QaScorecard represents a collection of questions to be scored during
  /// analysis.
  /// Structure is documented below.
  final pulumi.Input<List<QaScorecardRevisionSnapshot>?>? snapshots,

  /// State of the scorecard revision, indicating whether it's ready to
  /// be used in analysis.
  /// Possible values:
  /// EDITABLE
  /// TRAINING
  /// TRAINING_FAILED
  /// READY
  /// DELETING
  /// TRAINING_CANCELLED
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateIds': ?alternateIds,
      'createTime': ?createTime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'qaScorecard': ?qaScorecard,
      'qaScorecardRevisionId': ?qaScorecardRevisionId,
      'snapshots':
          ?pulumi.Input.mapOptionalInputValue<
            List<QaScorecardRevisionSnapshot>,
            List<Map<String, dynamic>>
          >(
            snapshots,
            (value) =>
                pulumi.Input.encodeList<
                  QaScorecardRevisionSnapshot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateIds: pulumi.decodeOptionalInput(
        map['alternateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      qaScorecard: pulumi.decodeOptionalInput(
        map['qaScorecard'],
        pulumi.decodeString,
      ),
      qaScorecardRevisionId: pulumi.decodeOptionalInput(
        map['qaScorecardRevisionId'],
        pulumi.decodeString,
      ),
      snapshots: pulumi.decodeOptionalInput(
        map['snapshots'],
        (value) =>
            pulumi.decodeObjectList(value, QaScorecardRevisionSnapshot.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
