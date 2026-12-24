// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_matching.dart';
import 'domain_rule_based_matching.dart';

/// {@template pulumi_customerprofiles_domain_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_customerprofiles_domain_domain_args_doc}
class const DomainArgs({
  /// The URL of the SQS dead letter queue, which is used for reporting errors associated with ingesting data from third party applications.
  final pulumi.Input<String?>? deadLetterQueueUrl,

  /// The default encryption key, which is an AWS managed key, is used when no specific type of encryption key is specified. It is used to encrypt all data before it is placed in permanent or semi-permanent storage.
  final pulumi.Input<String?>? defaultEncryptionKey,

  /// The default number of days until the data within the domain expires.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> defaultExpirationDays,

  /// The name for your Customer Profile domain. It must be unique for your AWS account.
  required final pulumi.Input<String> domainName,

  /// A block that specifies the process of matching duplicate profiles. Documented below.
  final pulumi.Input<DomainMatching?>? matching,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A block that specifies the process of matching duplicate profiles using the Rule-Based matching. Documented below.
  final pulumi.Input<DomainRuleBasedMatching?>? ruleBasedMatching,

  /// Tags to apply to the domain. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterQueueUrl': ?deadLetterQueueUrl,
      'defaultEncryptionKey': ?defaultEncryptionKey,
      'defaultExpirationDays': defaultExpirationDays,
      'domainName': domainName,
      'matching':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMatching,
            Map<String, dynamic>
          >(matching, (value) => value.toMap()),
      'region': ?region,
      'ruleBasedMatching':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRuleBasedMatching,
            Map<String, dynamic>
          >(ruleBasedMatching, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadLetterQueueUrl: pulumi.decodeOptionalInput(
        map['deadLetterQueueUrl'],
        pulumi.decodeString,
      ),
      defaultEncryptionKey: pulumi.decodeOptionalInput(
        map['defaultEncryptionKey'],
        pulumi.decodeString,
      ),
      defaultExpirationDays: pulumi.decodeInput(
        map['defaultExpirationDays'],
        pulumi.decodeInt,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      matching: pulumi.decodeOptionalObjectInput(
        map['matching'],
        DomainMatching.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleBasedMatching: pulumi.decodeOptionalObjectInput(
        map['ruleBasedMatching'],
        DomainRuleBasedMatching.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
