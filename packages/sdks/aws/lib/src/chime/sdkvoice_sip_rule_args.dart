// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdkvoice_sip_rule_target_application.dart';

/// {@template pulumi_chime_sdkvoice_sip_rule_sdkvoice_sip_rule_args_doc}
/// The set of arguments for SdkvoiceSipRule.
/// {@endtemplate}
/// {@macro pulumi_chime_sdkvoice_sip_rule_sdkvoice_sip_rule_args_doc}
class const SdkvoiceSipRuleArgs({
  /// Enables or disables a rule. You must disable rules before you can delete them.
  final pulumi.Input<bool?>? disabled,

  /// The name of the SIP rule.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of SIP media applications with priority and AWS Region. Only one SIP application per AWS Region can be used. See `targetApplications`.
  required final pulumi.Input<List<SdkvoiceSipRuleTargetApplication>>
  targetApplications,

  /// The type of trigger assigned to the SIP rule in `triggerValue`. Valid values are `RequestUriHostname` or `ToPhoneNumber`.
  required final pulumi.Input<String> triggerType,

  /// If `triggerType` is `RequestUriHostname`, the value can be the outbound host name of an Amazon Chime Voice Connector. If `triggerType` is `ToPhoneNumber`, the value can be a customer-owned phone number in the E164 format. The Sip Media Application specified in the Sip Rule is triggered if the request URI in an incoming SIP request matches the `RequestUriHostname`, or if the "To" header in the incoming SIP request matches the `ToPhoneNumber` value.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> triggerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'name': ?name,
      'region': ?region,
      'targetApplications':
          pulumi.Input.mapInputValue<
            List<SdkvoiceSipRuleTargetApplication>,
            List<Map<String, dynamic>>
          >(
            targetApplications,
            (value) =>
                pulumi.Input.encodeList<
                  SdkvoiceSipRuleTargetApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerType': triggerType,
      'triggerValue': triggerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetApplications: pulumi.decodeInput(
        map['targetApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          SdkvoiceSipRuleTargetApplication.fromMap,
        ),
      ),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
      triggerValue: pulumi.decodeInput(
        map['triggerValue'],
        pulumi.decodeString,
      ),
    );
  }
}
