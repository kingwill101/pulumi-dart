// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Cell resources.
class const CellState({
  /// ARN of the cell
  final pulumi.Input<String?>? arn,

  /// Unique name describing the cell.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? cellName,

  /// List of cell arns to add as nested fault domains within this cell.
  final pulumi.Input<List<String>?>? cells,

  /// List of readiness scopes (recovery groups or cells) that contain this cell.
  final pulumi.Input<List<String>?>? parentReadinessScopes,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cellName': ?cellName,
      'cells': ?cells,
      'parentReadinessScopes': ?parentReadinessScopes,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cellName: pulumi.decodeOptionalInput(
        map['cellName'],
        pulumi.decodeString,
      ),
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parentReadinessScopes: pulumi.decodeOptionalInput(
        map['parentReadinessScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
