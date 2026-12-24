// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigPrefixConfig({
  /// Level of granularity included in the prefix. Valid values are `YEAR`, `MONTH`, `DAY`, `HOUR`, and `MINUTE`.
  final pulumi.Input<String?>? prefixFormat,

  /// Whether the destination file path includes either or both of the selected elements. Valid values are `EXECUTION_ID` and `SCHEMA_VERSION`.
  final pulumi.Input<List<String>?>? prefixHierarchies,

  /// Format of the prefix, and whether it applies to the file name, file path, or both. Valid values are `FILENAME`, `PATH`, and `PATH_AND_FILENAME`.
  final pulumi.Input<String?>? prefixType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefixFormat': ?prefixFormat,
      'prefixHierarchies': ?prefixHierarchies,
      'prefixType': ?prefixType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefixFormat: pulumi.decodeOptionalInput(
        map['prefixFormat'],
        pulumi.decodeString,
      ),
      prefixHierarchies: pulumi.decodeOptionalInput(
        map['prefixHierarchies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixType: pulumi.decodeOptionalInput(
        map['prefixType'],
        pulumi.decodeString,
      ),
    );
  }
}
