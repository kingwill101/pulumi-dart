// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_firewall_action_set_header_action_response.dart';
import 'google_cloud_recaptchaenterprise_v1_firewall_action_substitute_action_response.dart';

/// An individual action. Each action represents what to do if a policy matches.
class const GoogleCloudRecaptchaenterpriseV1FirewallActionResponse({
  /// The user request did not match any policy and should be allowed access to the requested resource.
  required final pulumi.Input<Map<String, dynamic>> allow,

  /// This action will deny access to a given page. The user will get an HTTP error code.
  required final pulumi.Input<Map<String, dynamic>> block,

  /// This action will redirect the request to a ReCaptcha interstitial to attach a token.
  required final pulumi.Input<Map<String, dynamic>> redirect,

  /// This action will set a custom header but allow the request to continue to the customer backend.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderActionResponse
  >
  setHeader,

  /// This action will transparently serve a different page to an offending user.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteActionResponse
  >
  substitute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': allow,
      'block': block,
      'redirect': redirect,
      'setHeader':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderActionResponse,
            Map<String, dynamic>
          >(setHeader, (value) => value.toMap()),
      'substitute':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteActionResponse,
            Map<String, dynamic>
          >(substitute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeInput(
        map['allow'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      block: pulumi.decodeInput(
        map['block'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      redirect: pulumi.decodeInput(
        map['redirect'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      setHeader: pulumi.decodeObjectInput(
        map['setHeader'],
        GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderActionResponse
            .fromMap,
      ),
      substitute: pulumi.decodeObjectInput(
        map['substitute'],
        GoogleCloudRecaptchaenterpriseV1FirewallActionSubstituteActionResponse
            .fromMap,
      ),
    );
  }
}
