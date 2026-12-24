// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_rule.dart';
import 'tag.dart';
import 'unused_access_configuration.dart';

/// Definition of awsAccessAnalyzerAnalyzer
class const AwsAccessAnalyzerAnalyzerProperties({
  /// The configuration for the analyzer
  final pulumi.Input<UnusedAccessConfiguration?>? analyzerConfiguration,

  /// Analyzer name
  final pulumi.Input<String?>? analyzerName,

  /// Property archiveRules
  final pulumi.Input<List<ArchiveRule>?>? archiveRules,

  /// Amazon Resource Name (ARN) of the analyzer
  final pulumi.Input<String?>? arn,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<Tag>?>? tags,

  /// The type of the analyzer, must be one of ACCOUNT, ORGANIZATION, ACCOUNT_UNUSED_ACCESS or ORGANIZATION_UNUSED_ACCESS
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyzerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            UnusedAccessConfiguration,
            Map<String, dynamic>
          >(analyzerConfiguration, (value) => value.toMap()),
      'analyzerName': ?analyzerName,
      'archiveRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArchiveRule>,
            List<Map<String, dynamic>>
          >(
            archiveRules,
            (value) =>
                pulumi.Input.encodeList<ArchiveRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'arn': ?arn,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyzerConfiguration: pulumi.decodeOptionalObjectInput(
        map['analyzerConfiguration'],
        UnusedAccessConfiguration.fromMap,
      ),
      analyzerName: pulumi.decodeOptionalInput(
        map['analyzerName'],
        pulumi.decodeString,
      ),
      archiveRules: pulumi.decodeOptionalInput(
        map['archiveRules'],
        (value) => pulumi.decodeObjectList(value, ArchiveRule.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
