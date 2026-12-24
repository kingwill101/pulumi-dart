// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_template_event_subscription.dart';

/// {@template pulumi_inspector_assessment_template_assessment_template_args_doc}
/// The set of arguments for AssessmentTemplate.
/// {@endtemplate}
/// {@macro pulumi_inspector_assessment_template_assessment_template_args_doc}
class const AssessmentTemplateArgs({
  /// The duration of the inspector run.
  required final pulumi.Input<int> duration,

  /// A block that enables sending notifications about a specified assessment template event to a designated SNS topic. See Event Subscriptions for details.
  final pulumi.Input<List<AssessmentTemplateEventSubscription>?>?
  eventSubscriptions,

  /// The name of the assessment template.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The rules to be used during the run.
  required final pulumi.Input<List<String>> rulesPackageArns,

  /// Key-value map of tags for the Inspector assessment template. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The assessment target ARN to attach the template to.
  required final pulumi.Input<String> targetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'eventSubscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssessmentTemplateEventSubscription>,
            List<Map<String, dynamic>>
          >(
            eventSubscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  AssessmentTemplateEventSubscription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'rulesPackageArns': rulesPackageArns,
      'tags': ?tags,
      'targetArn': targetArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeInt),
      eventSubscriptions: pulumi.decodeOptionalInput(
        map['eventSubscriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          AssessmentTemplateEventSubscription.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rulesPackageArns: pulumi.decodeInput(
        map['rulesPackageArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetArn: pulumi.decodeInput(map['targetArn'], pulumi.decodeString),
    );
  }
}
