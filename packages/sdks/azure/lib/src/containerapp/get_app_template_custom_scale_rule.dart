// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_custom_scale_rule_authentication.dart';

class const GetAppTemplateCustomScaleRule({
  required final pulumi.Input<List<GetAppTemplateCustomScaleRuleAuthentication>>
  authentications,
  required final pulumi.Input<String> customRuleType,

  /// ID of the System or User Managed Identity used to execute scale rule.
  required final pulumi.Input<String> identityId,
  required final pulumi.Input<Map<String, String>> metadata,

  /// The name of the Container App.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateCustomScaleRuleAuthentication>,
            List<Map<String, dynamic>>
          >(
            authentications,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateCustomScaleRuleAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customRuleType': customRuleType,
      'identityId': identityId,
      'metadata': metadata,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeInput(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateCustomScaleRuleAuthentication.fromMap,
        ),
      ),
      customRuleType: pulumi.decodeInput(
        map['customRuleType'],
        pulumi.decodeString,
      ),
      identityId: pulumi.decodeInput(map['identityId'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
