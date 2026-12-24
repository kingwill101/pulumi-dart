// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certifiate_certificate_policy_lifetime_action_action.dart';
import 'certifiate_certificate_policy_lifetime_action_trigger.dart';

class const CertifiateCertificatePolicyLifetimeAction({
  /// A `action` block as defined below.
  required final pulumi.Input<CertifiateCertificatePolicyLifetimeActionAction>
  action,

  /// A `trigger` block as defined below.
  required final pulumi.Input<CertifiateCertificatePolicyLifetimeActionTrigger>
  trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            CertifiateCertificatePolicyLifetimeActionAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<
            CertifiateCertificatePolicyLifetimeActionTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        CertifiateCertificatePolicyLifetimeActionAction.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        CertifiateCertificatePolicyLifetimeActionTrigger.fromMap,
      ),
    );
  }
}
