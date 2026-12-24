// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_layout_response.dart';
import 'dashboard_filter_response.dart';
import 'grid_layout_response.dart';
import 'mosaic_layout_response.dart';
import 'row_layout_response.dart';

/// Result data returned by getDashboard.
class const GetDashboardResult({
  /// The content is divided into equally spaced columns and the widgets are arranged vertically.
  final ColumnLayoutResponse? columnLayout,

  /// Filters to reduce the amount of data charted based on the filter criteria.
  final List<DashboardFilterResponse>? dashboardFilters,

  /// The mutable, human-readable name.
  final String? displayName,

  /// etag is used for optimistic concurrency control as a way to help prevent simultaneous updates of a policy from overwriting each other. An etag is returned in the response to GetDashboard, and users are expected to put that etag in the request to UpdateDashboard to ensure that their change will be applied to the same version of the Dashboard configuration. The field should not be passed during dashboard creation.
  final String? etag,

  /// Content is arranged with a basic layout that re-flows a simple list of informational elements like widgets or tiles.
  final GridLayoutResponse? gridLayout,

  /// Labels applied to the dashboard
  final Map<String, String>? labels,

  /// The content is arranged as a grid of tiles, with each content widget occupying one or more grid blocks.
  final MosaicLayoutResponse? mosaicLayout,

  /// Immutable. The resource name of the dashboard.
  final String? name,

  /// The content is divided into equally spaced rows and the widgets are arranged horizontally.
  final RowLayoutResponse? rowLayout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnLayout': ?columnLayout?.toMap(),
      'dashboardFilters': ?switch (dashboardFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DashboardFilterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'displayName': ?displayName,
      'etag': ?etag,
      'gridLayout': ?gridLayout?.toMap(),
      'labels': ?labels,
      'mosaicLayout': ?mosaicLayout?.toMap(),
      'name': ?name,
      'rowLayout': ?rowLayout?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnLayout: pulumi.decodeNullableObject(
        map['columnLayout'],
        ColumnLayoutResponse.fromMap,
      ),
      dashboardFilters: pulumi.decodeOptional(
        map['dashboardFilters'],
        (value) =>
            pulumi.decodeObjectList(value, DashboardFilterResponse.fromMap),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      gridLayout: pulumi.decodeNullableObject(
        map['gridLayout'],
        GridLayoutResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mosaicLayout: pulumi.decodeNullableObject(
        map['mosaicLayout'],
        MosaicLayoutResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rowLayout: pulumi.decodeNullableObject(
        map['rowLayout'],
        RowLayoutResponse.fromMap,
      ),
    );
  }
}
