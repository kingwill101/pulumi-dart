// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_input_catalog.dart';
import 'open_lineage_job_input_symlink.dart';

class const OpenLineageJobInput({
  /// Catalog information for the dataset.
  /// Structure is documented below.
  final pulumi.Input<OpenLineageJobInputCatalog?>? catalog,

  /// Name of the source dataset.
  required final pulumi.Input<String> name,

  /// Namespace of the source dataset.
  required final pulumi.Input<String> namespace,

  /// Symlink targets for the dataset.
  /// Structure is documented below.
  final pulumi.Input<List<OpenLineageJobInputSymlink>?>? symlinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog':
          ?pulumi.Input.mapOptionalInputValue<
            OpenLineageJobInputCatalog,
            Map<String, dynamic>
          >(catalog, (value) => value.toMap()),
      'name': name,
      'namespace': namespace,
      'symlinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobInputSymlink>,
            List<Map<String, dynamic>>
          >(
            symlinks,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobInputSymlink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeOptionalObjectInput(
        map['catalog'],
        OpenLineageJobInputCatalog.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      symlinks: pulumi.decodeOptionalInput(
        map['symlinks'],
        (value) =>
            pulumi.decodeObjectList(value, OpenLineageJobInputSymlink.fromMap),
      ),
    );
  }
}
