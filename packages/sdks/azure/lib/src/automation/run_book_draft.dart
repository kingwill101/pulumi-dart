// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_book_draft_content_link.dart';
import 'run_book_draft_parameter.dart';

class const RunBookDraft({
  /// A `publishContentLink` block as defined above.
  final pulumi.Input<RunBookDraftContentLink?>? contentLink,
  final pulumi.Input<String?>? creationTime,

  /// Whether the draft in edit mode.
  final pulumi.Input<bool?>? editModeEnabled,
  final pulumi.Input<String?>? lastModifiedTime,

  /// Specifies the output types of the runbook.
  final pulumi.Input<List<String>?>? outputTypes,

  /// A list of `parameters` block as defined below.
  final pulumi.Input<List<RunBookDraftParameter>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentLink':
          ?pulumi.Input.mapOptionalInputValue<
            RunBookDraftContentLink,
            Map<String, dynamic>
          >(contentLink, (value) => value.toMap()),
      'creationTime': ?creationTime,
      'editModeEnabled': ?editModeEnabled,
      'lastModifiedTime': ?lastModifiedTime,
      'outputTypes': ?outputTypes,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunBookDraftParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RunBookDraftParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentLink: pulumi.decodeOptionalObjectInput(
        map['contentLink'],
        RunBookDraftContentLink.fromMap,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      editModeEnabled: pulumi.decodeOptionalInput(
        map['editModeEnabled'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      outputTypes: pulumi.decodeOptionalInput(
        map['outputTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, RunBookDraftParameter.fromMap),
      ),
    );
  }
}
