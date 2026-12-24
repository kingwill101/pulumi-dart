// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_http_scale_rule_authentication.dart';

class const GetAppTemplateHttpScaleRule({
  required final pulumi.Input<List<GetAppTemplateHttpScaleRuleAuthentication>>
  authentications,
  required final pulumi.Input<String> concurrentRequests,

  /// The name of the Container App.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateHttpScaleRuleAuthentication>,
            List<Map<String, dynamic>>
          >(
            authentications,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateHttpScaleRuleAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'concurrentRequests': concurrentRequests,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeInput(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateHttpScaleRuleAuthentication.fromMap,
        ),
      ),
      concurrentRequests: pulumi.decodeInput(
        map['concurrentRequests'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
