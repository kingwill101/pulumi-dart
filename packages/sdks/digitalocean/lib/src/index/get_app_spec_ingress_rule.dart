// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_ingress_rule_component.dart';
import 'get_app_spec_ingress_rule_cors.dart';
import 'get_app_spec_ingress_rule_match.dart';
import 'get_app_spec_ingress_rule_redirect.dart';

class const GetAppSpecIngressRule({
  final pulumi.Input<GetAppSpecIngressRuleComponent?>? component,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<GetAppSpecIngressRuleCors?>? cors,
  final pulumi.Input<GetAppSpecIngressRuleMatch?>? match,
  final pulumi.Input<GetAppSpecIngressRuleRedirect?>? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleComponent,
            Map<String, dynamic>
          >(component, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeOptionalObjectInput(
        map['component'],
        GetAppSpecIngressRuleComponent.fromMap,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        GetAppSpecIngressRuleCors.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        GetAppSpecIngressRuleMatch.fromMap,
      ),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        GetAppSpecIngressRuleRedirect.fromMap,
      ),
    );
  }
}
