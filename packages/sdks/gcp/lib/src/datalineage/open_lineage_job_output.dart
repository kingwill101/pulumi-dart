// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_output_catalog.dart';
import 'open_lineage_job_output_column_lineage.dart';
import 'open_lineage_job_output_symlink.dart';

class const OpenLineageJobOutput({
  /// Catalog information for the dataset.
  /// Structure is documented below.
  final pulumi.Input<OpenLineageJobOutputCatalog?>? catalog,

  /// Column-level lineage information for the output dataset.
  /// Structure is documented below.
  final pulumi.Input<OpenLineageJobOutputColumnLineage?>? columnLineage,

  /// Name of the dataset.
  required final pulumi.Input<String> name,

  /// Namespace of the dataset.
  required final pulumi.Input<String> namespace,

  /// Symlink targets for the dataset.
  /// Structure is documented below.
  final pulumi.Input<List<OpenLineageJobOutputSymlink>?>? symlinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog':
          ?pulumi.Input.mapOptionalInputValue<
            OpenLineageJobOutputCatalog,
            Map<String, dynamic>
          >(catalog, (value) => value.toMap()),
      'columnLineage':
          ?pulumi.Input.mapOptionalInputValue<
            OpenLineageJobOutputColumnLineage,
            Map<String, dynamic>
          >(columnLineage, (value) => value.toMap()),
      'name': name,
      'namespace': namespace,
      'symlinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobOutputSymlink>,
            List<Map<String, dynamic>>
          >(
            symlinks,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutputSymlink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeOptionalObjectInput(
        map['catalog'],
        OpenLineageJobOutputCatalog.fromMap,
      ),
      columnLineage: pulumi.decodeOptionalObjectInput(
        map['columnLineage'],
        OpenLineageJobOutputColumnLineage.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      symlinks: pulumi.decodeOptionalInput(
        map['symlinks'],
        (value) =>
            pulumi.decodeObjectList(value, OpenLineageJobOutputSymlink.fromMap),
      ),
    );
  }
}
