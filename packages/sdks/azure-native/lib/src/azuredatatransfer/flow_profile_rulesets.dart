// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'antivirus_ruleset.dart';
import 'archive_ruleset.dart';
import 'data_size_ruleset.dart';
import 'mime_filter_ruleset.dart';
import 'text_matching_ruleset.dart';
import 'xml_filter_ruleset.dart';

/// The allowed set of configurable rulesets for a FlowProfile resource, used during data replication. All rulesets are optional, and any ruleset configured will be applied to every applicable replicating data. Any data that fails a ruleset will be denied replication. If a ruleset is not configured then the ruleset is considered disabled and will not apply towards replicating data.
class const FlowProfileRulesets({
  /// Antivirus scanning rules for replicated data.
  final pulumi.Input<AntivirusRuleset?>? antivirus,

  /// Rules for handling archive files during replication.
  final pulumi.Input<ArchiveRuleset?>? archives,

  /// Rules that enforce minimum and maximum data size limits.
  final pulumi.Input<DataSizeRuleset?>? dataSize,

  /// Rules for filtering files based on MIME types.
  final pulumi.Input<MimeFilterRuleset?>? mimeFilters,

  /// Rules for detecting and blocking specific text patterns.
  final pulumi.Input<TextMatchingRuleset?>? textMatching,

  /// Rules for filtering XML content using XSD schemas.
  final pulumi.Input<XmlFilterRuleset?>? xmlFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antivirus':
          ?pulumi.Input.mapOptionalInputValue<
            AntivirusRuleset,
            Map<String, dynamic>
          >(antivirus, (value) => value.toMap()),
      'archives':
          ?pulumi.Input.mapOptionalInputValue<
            ArchiveRuleset,
            Map<String, dynamic>
          >(archives, (value) => value.toMap()),
      'dataSize':
          ?pulumi.Input.mapOptionalInputValue<
            DataSizeRuleset,
            Map<String, dynamic>
          >(dataSize, (value) => value.toMap()),
      'mimeFilters':
          ?pulumi.Input.mapOptionalInputValue<
            MimeFilterRuleset,
            Map<String, dynamic>
          >(mimeFilters, (value) => value.toMap()),
      'textMatching':
          ?pulumi.Input.mapOptionalInputValue<
            TextMatchingRuleset,
            Map<String, dynamic>
          >(textMatching, (value) => value.toMap()),
      'xmlFilters':
          ?pulumi.Input.mapOptionalInputValue<
            XmlFilterRuleset,
            Map<String, dynamic>
          >(xmlFilters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antivirus: pulumi.decodeOptionalObjectInput(
        map['antivirus'],
        AntivirusRuleset.fromMap,
      ),
      archives: pulumi.decodeOptionalObjectInput(
        map['archives'],
        ArchiveRuleset.fromMap,
      ),
      dataSize: pulumi.decodeOptionalObjectInput(
        map['dataSize'],
        DataSizeRuleset.fromMap,
      ),
      mimeFilters: pulumi.decodeOptionalObjectInput(
        map['mimeFilters'],
        MimeFilterRuleset.fromMap,
      ),
      textMatching: pulumi.decodeOptionalObjectInput(
        map['textMatching'],
        TextMatchingRuleset.fromMap,
      ),
      xmlFilters: pulumi.decodeOptionalObjectInput(
        map['xmlFilters'],
        XmlFilterRuleset.fromMap,
      ),
    );
  }
}
