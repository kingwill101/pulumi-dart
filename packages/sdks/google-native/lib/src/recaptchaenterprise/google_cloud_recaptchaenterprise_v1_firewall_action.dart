// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_firewall_action_set_header_action.dart';
import 'google_cloud_recaptchaenterprise_v1_firewall_action_substitute_action.dart';

/// An individual action. Each action represents what to do if a policy matches.
class const GoogleCloudRecaptchaenterpriseV1FirewallAction({
  /// The user request did not match any policy and should be allowed access to the requested resource.
  final pulumi.Input<Map<String, dynamic>?>? allow,

  /// This action will deny access to a given page. The user will get an HTTP error code.
  final pulumi.Input<Map<String, dynamic>?>? block,

  /// This action will redirect the request to a ReCaptcha interstitial to attach a token.
  final pulumi.Input<Map<String, dynamic>?>? redirect,

  /// This action will set a custom header but allow the request to continue to the customer backend.
  final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderAction?
  >?
  setHeader,

  /// This action will transparently serve a different page to an offending user.
  final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteAction?
  >?
  substitute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': ?allow,
      'block': ?block,
      'redirect': ?redirect,
      'setHeader':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderAction,
            Map<String, dynamic>
          >(setHeader, (value) => value.toMap()),
      'substitute':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteAction,
            Map<String, dynamic>
          >(substitute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalInput(
        map['allow'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      block: pulumi.decodeOptionalInput(
        map['block'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      redirect: pulumi.decodeOptionalInput(
        map['redirect'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      setHeader: pulumi.decodeOptionalObjectInput(
        map['setHeader'],
        GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderAction.fromMap,
      ),
      substitute: pulumi.decodeOptionalObjectInput(
        map['substitute'],
        GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteAction.fromMap,
      ),
    );
  }
}
