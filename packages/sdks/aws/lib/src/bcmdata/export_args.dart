// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_export.dart';
import 'export_timeouts.dart';

/// {@template pulumi_bcmdata_export_export_args_doc}
/// The set of arguments for Export.
/// {@endtemplate}
/// {@macro pulumi_bcmdata_export_export_args_doc}
class const ExportArgs({
  /// Details of the export, including data query, name, description, and destination configuration. See the `export` block below.
  final pulumi.Input<ExportExport?>? export,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ExportTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'export':
          ?pulumi.Input.mapOptionalInputValue<
            ExportExport,
            Map<String, dynamic>
          >(export, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ExportTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      export: pulumi.decodeOptionalObjectInput(
        map['export'],
        ExportExport.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ExportTimeouts.fromMap,
      ),
    );
  }
}
