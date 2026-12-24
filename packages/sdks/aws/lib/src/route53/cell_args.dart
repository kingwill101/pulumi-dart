// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_recovery_readiness_cell_cell_args_doc}
/// The set of arguments for Cell.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_readiness_cell_cell_args_doc}
class const CellArgs({
  /// Unique name describing the cell.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> cellName,

  /// List of cell arns to add as nested fault domains within this cell.
  final pulumi.Input<List<String>?>? cells,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cellName': cellName,
      'cells': ?cells,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cellName: pulumi.decodeInput(map['cellName'], pulumi.decodeString),
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
