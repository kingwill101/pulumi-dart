// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_template_azure_queue_scale_rule_authentication.dart';

class const AppTemplateAzureQueueScaleRule({
  /// One or more `authentication` blocks as defined below.
  required final pulumi.Input<
    List<AppTemplateAzureQueueScaleRuleAuthentication>
  >
  authentications,

  /// The name of the Scaling Rule
  required final pulumi.Input<String> name,

  /// The value of the length of the queue to trigger scaling actions.
  required final pulumi.Input<int> queueLength,

  /// The name of the Azure Queue
  required final pulumi.Input<String> queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications':
          pulumi.Input.mapInputValue<
            List<AppTemplateAzureQueueScaleRuleAuthentication>,
            List<Map<String, dynamic>>
          >(
            authentications,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateAzureQueueScaleRuleAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'queueLength': queueLength,
      'queueName': queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeInput(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          AppTemplateAzureQueueScaleRuleAuthentication.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      queueLength: pulumi.decodeInput(map['queueLength'], pulumi.decodeInt),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
    );
  }
}
