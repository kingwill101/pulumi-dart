// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_template_http_scale_rule_authentication.dart';

class const AppTemplateHttpScaleRule({
  /// Zero or more `authentication` blocks as defined below.
  final pulumi.Input<List<AppTemplateHttpScaleRuleAuthentication>?>?
  authentications,

  /// The number of concurrent requests to trigger scaling.
  required final pulumi.Input<String> concurrentRequests,

  /// The name of the Scaling Rule
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateHttpScaleRuleAuthentication>,
            List<Map<String, dynamic>>
          >(
            authentications,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateHttpScaleRuleAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'concurrentRequests': concurrentRequests,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeOptionalInput(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          AppTemplateHttpScaleRuleAuthentication.fromMap,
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
