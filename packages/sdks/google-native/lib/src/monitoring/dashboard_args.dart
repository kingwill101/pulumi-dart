// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_layout.dart';
import 'dashboard_filter.dart';
import 'grid_layout.dart';
import 'mosaic_layout.dart';
import 'row_layout.dart';

/// {@template pulumi_monitoring_v1_dashboard_args_doc}
/// The set of arguments for Dashboard.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v1_dashboard_args_doc}
class const DashboardArgs({
  /// The content is divided into equally spaced columns and the widgets are arranged vertically.
  final pulumi.Input<ColumnLayout?>? columnLayout,

  /// Filters to reduce the amount of data charted based on the filter criteria.
  final pulumi.Input<List<DashboardFilter>?>? dashboardFilters,

  /// The mutable, human-readable name.
  required final pulumi.Input<String> displayName,

  /// etag is used for optimistic concurrency control as a way to help prevent simultaneous updates of a policy from overwriting each other. An etag is returned in the response to GetDashboard, and users are expected to put that etag in the request to UpdateDashboard to ensure that their change will be applied to the same version of the Dashboard configuration. The field should not be passed during dashboard creation.
  final pulumi.Input<String?>? etag,

  /// Content is arranged with a basic layout that re-flows a simple list of informational elements like widgets or tiles.
  final pulumi.Input<GridLayout?>? gridLayout,

  /// Labels applied to the dashboard
  final pulumi.Input<Map<String, String>?>? labels,

  /// The content is arranged as a grid of tiles, with each content widget occupying one or more grid blocks.
  final pulumi.Input<MosaicLayout?>? mosaicLayout,

  /// Immutable. The resource name of the dashboard.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The content is divided into equally spaced rows and the widgets are arranged horizontally.
  final pulumi.Input<RowLayout?>? rowLayout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnLayout':
          ?pulumi.Input.mapOptionalInputValue<
            ColumnLayout,
            Map<String, dynamic>
          >(columnLayout, (value) => value.toMap()),
      'dashboardFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardFilter>,
            List<Map<String, dynamic>>
          >(
            dashboardFilters,
            (value) =>
                pulumi.Input.encodeList<DashboardFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'displayName': displayName,
      'etag': ?etag,
      'gridLayout':
          ?pulumi.Input.mapOptionalInputValue<GridLayout, Map<String, dynamic>>(
            gridLayout,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'mosaicLayout':
          ?pulumi.Input.mapOptionalInputValue<
            MosaicLayout,
            Map<String, dynamic>
          >(mosaicLayout, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'rowLayout':
          ?pulumi.Input.mapOptionalInputValue<RowLayout, Map<String, dynamic>>(
            rowLayout,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnLayout: pulumi.decodeOptionalObjectInput(
        map['columnLayout'],
        ColumnLayout.fromMap,
      ),
      dashboardFilters: pulumi.decodeOptionalInput(
        map['dashboardFilters'],
        (value) => pulumi.decodeObjectList(value, DashboardFilter.fromMap),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      gridLayout: pulumi.decodeOptionalObjectInput(
        map['gridLayout'],
        GridLayout.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mosaicLayout: pulumi.decodeOptionalObjectInput(
        map['mosaicLayout'],
        MosaicLayout.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rowLayout: pulumi.decodeOptionalObjectInput(
        map['rowLayout'],
        RowLayout.fromMap,
      ),
    );
  }
}
