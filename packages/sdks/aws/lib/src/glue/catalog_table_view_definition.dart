// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_view_definition_representation.dart';

class const CatalogTableViewDefinition({
  /// Definer of a view in SQL.
  final pulumi.Input<String?>? definer,

  /// You can set this flag as true to instruct the engine not to push user-provided operations into the logical plan of the view during query planning. However, setting this flag does not guarantee that the engine will comply. Refer to the engine's documentation to understand the guarantees provided, if any.
  final pulumi.Input<bool?>? isProtected,

  /// Type of the materialized view's last refresh. Valid values: `FULL`, `INCREMENTAL`.
  final pulumi.Input<String?>? lastRefreshType,

  /// Auto refresh interval in seconds for the materialized view.
  final pulumi.Input<int?>? refreshSeconds,

  /// List of structures that contains the dialect of the view, and the query that defines the view. See `representations` below.
  final pulumi.Input<List<CatalogTableViewDefinitionRepresentation>?>?
  representations,

  /// List of the Apache Iceberg table versions referenced by the materialized view.
  final pulumi.Input<List<int>?>? subObjectVersionIds,

  /// List of base table ARNs that make up the view.
  final pulumi.Input<List<String>?>? subObjects,

  /// ID value that identifies this view's version. For materialized views, the version ID is the Apache Iceberg table's snapshot ID.
  final pulumi.Input<int?>? viewVersionId,

  /// Version ID of the Apache Iceberg table.
  final pulumi.Input<String?>? viewVersionToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definer': ?definer,
      'isProtected': ?isProtected,
      'lastRefreshType': ?lastRefreshType,
      'refreshSeconds': ?refreshSeconds,
      'representations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CatalogTableViewDefinitionRepresentation>,
            List<Map<String, dynamic>>
          >(
            representations,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogTableViewDefinitionRepresentation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subObjectVersionIds': ?subObjectVersionIds,
      'subObjects': ?subObjects,
      'viewVersionId': ?viewVersionId,
      'viewVersionToken': ?viewVersionToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definer: pulumi.decodeOptionalInput(map['definer'], pulumi.decodeString),
      isProtected: pulumi.decodeOptionalInput(
        map['isProtected'],
        pulumi.decodeBool,
      ),
      lastRefreshType: pulumi.decodeOptionalInput(
        map['lastRefreshType'],
        pulumi.decodeString,
      ),
      refreshSeconds: pulumi.decodeOptionalInput(
        map['refreshSeconds'],
        pulumi.decodeInt,
      ),
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogTableViewDefinitionRepresentation.fromMap,
        ),
      ),
      subObjectVersionIds: pulumi.decodeOptionalInput(
        map['subObjectVersionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      subObjects: pulumi.decodeOptionalInput(
        map['subObjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      viewVersionId: pulumi.decodeOptionalInput(
        map['viewVersionId'],
        pulumi.decodeInt,
      ),
      viewVersionToken: pulumi.decodeOptionalInput(
        map['viewVersionToken'],
        pulumi.decodeString,
      ),
    );
  }
}
