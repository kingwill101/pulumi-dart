// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link.dart';
import 'runbook_parameter.dart';

class const RunbookDraft({
  /// Gets or sets the creation time of the runbook draft.
  final pulumi.Input<String?>? creationTime,

  /// Gets or sets the draft runbook content link.
  final pulumi.Input<ContentLink?>? draftContentLink,

  /// Gets or sets whether runbook is in edit mode.
  final pulumi.Input<bool?>? inEdit,

  /// Gets or sets the last modified time of the runbook draft.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Gets or sets the runbook output types.
  final pulumi.Input<List<String>?>? outputTypes,

  /// Gets or sets the runbook draft parameters.
  final pulumi.Input<Map<String, RunbookParameter>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'draftContentLink':
          ?pulumi.Input.mapOptionalInputValue<
            ContentLink,
            Map<String, dynamic>
          >(draftContentLink, (value) => value.toMap()),
      'inEdit': ?inEdit,
      'lastModifiedTime': ?lastModifiedTime,
      'outputTypes': ?outputTypes,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, RunbookParameter>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  RunbookParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      draftContentLink: pulumi.decodeOptionalObjectInput(
        map['draftContentLink'],
        ContentLink.fromMap,
      ),
      inEdit: pulumi.decodeOptionalInput(map['inEdit'], pulumi.decodeBool),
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
        (value) => pulumi.decodeObjectMap(value, RunbookParameter.fromMap),
      ),
    );
  }
}
