// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_rule_response.dart';
import 'tag_response.dart';
import 'unused_access_configuration_response.dart';

/// Definition of awsAccessAnalyzerAnalyzer
class const AwsAccessAnalyzerAnalyzerPropertiesResponse({
  /// The configuration for the analyzer
  final pulumi.Input<UnusedAccessConfigurationResponse?>? analyzerConfiguration,

  /// Analyzer name
  final pulumi.Input<String?>? analyzerName,

  /// Property archiveRules
  final pulumi.Input<List<ArchiveRuleResponse>?>? archiveRules,

  /// Amazon Resource Name (ARN) of the analyzer
  final pulumi.Input<String?>? arn,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The type of the analyzer, must be one of ACCOUNT, ORGANIZATION, ACCOUNT_UNUSED_ACCESS or ORGANIZATION_UNUSED_ACCESS
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyzerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            UnusedAccessConfigurationResponse,
            Map<String, dynamic>
          >(analyzerConfiguration, (value) => value.toMap()),
      'analyzerName': ?analyzerName,
      'archiveRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArchiveRuleResponse>,
            List<Map<String, dynamic>>
          >(
            archiveRules,
            (value) =>
                pulumi.Input.encodeList<
                  ArchiveRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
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
        UnusedAccessConfigurationResponse.fromMap,
      ),
      analyzerName: pulumi.decodeOptionalInput(
        map['analyzerName'],
        pulumi.decodeString,
      ),
      archiveRules: pulumi.decodeOptionalInput(
        map['archiveRules'],
        (value) => pulumi.decodeObjectList(value, ArchiveRuleResponse.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
