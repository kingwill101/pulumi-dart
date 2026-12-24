// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_table_microsoft_column.dart';
import 'workspace_table_microsoft_standard_column.dart';

/// Input properties used for looking up and filtering WorkspaceTableMicrosoft resources.
class const WorkspaceTableMicrosoftState({
  /// One or more `column` blocks as defined below.
  final pulumi.Input<List<WorkspaceTableMicrosoftColumn>?>? columns,

  /// A description of the table.
  final pulumi.Input<String?>? description,

  /// The display name of the table.
  final pulumi.Input<String?>? displayName,

  /// Specifies a list of table labels.
  final pulumi.Input<List<String>?>? labels,

  /// The name which should be used for this Log Analytics Workspace Table Microsoft. Possible values are `Alert`, `AppCenterError`, `ComputerGroup`, `InsightsMetrics`, `Operation` and `Usage`. Changing this forces a new Log Analytics Workspace Table Microsoft to be created.
  final pulumi.Input<String?>? name,

  /// The table retention in days, between `4` and `730`.
  ///
  /// &gt; **Note:** `retentionInDays` must be less than or equal to `totalRetentionInDays`.
  final pulumi.Input<int?>? retentionInDays,

  /// The list of solutions associated with this table.
  final pulumi.Input<List<String>?>? solutions,

  /// A `standardColumn` block as defined below.
  final pulumi.Input<List<WorkspaceTableMicrosoftStandardColumn>?>?
  standardColumns,

  /// The table total retention in days, between `4` and `4383`.
  final pulumi.Input<int?>? totalRetentionInDays,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Log Analytics Workspace Table Microsoft to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkspaceTableMicrosoftColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  WorkspaceTableMicrosoftColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'retentionInDays': ?retentionInDays,
      'solutions': ?solutions,
      'standardColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkspaceTableMicrosoftStandardColumn>,
            List<Map<String, dynamic>>
          >(
            standardColumns,
            (value) =>
                pulumi.Input.encodeList<
                  WorkspaceTableMicrosoftStandardColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalRetentionInDays': ?totalRetentionInDays,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkspaceTableMicrosoftColumn.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      solutions: pulumi.decodeOptionalInput(
        map['solutions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      standardColumns: pulumi.decodeOptionalInput(
        map['standardColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkspaceTableMicrosoftStandardColumn.fromMap,
        ),
      ),
      totalRetentionInDays: pulumi.decodeOptionalInput(
        map['totalRetentionInDays'],
        pulumi.decodeInt,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
