// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_azure_queue_scale_rule_authentication.dart';

class const GetAppTemplateAzureQueueScaleRule({
  required final pulumi.Input<
    List<GetAppTemplateAzureQueueScaleRuleAuthentication>
  >
  authentications,

  /// The name of the Container App.
  required final pulumi.Input<String> name,
  required final pulumi.Input<int> queueLength,
  required final pulumi.Input<String> queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateAzureQueueScaleRuleAuthentication>,
            List<Map<String, dynamic>>
          >(
            authentications,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateAzureQueueScaleRuleAuthentication,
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
          GetAppTemplateAzureQueueScaleRuleAuthentication.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      queueLength: pulumi.decodeInput(map['queueLength'], pulumi.decodeInt),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
    );
  }
}
