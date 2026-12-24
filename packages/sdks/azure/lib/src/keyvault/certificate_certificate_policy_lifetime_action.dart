// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_policy_lifetime_action_action.dart';
import 'certificate_certificate_policy_lifetime_action_trigger.dart';

class const CertificateCertificatePolicyLifetimeAction({
  /// A `action` block as defined below.
  required final pulumi.Input<CertificateCertificatePolicyLifetimeActionAction>
  action,

  /// A `trigger` block as defined below.
  required final pulumi.Input<CertificateCertificatePolicyLifetimeActionTrigger>
  trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            CertificateCertificatePolicyLifetimeActionAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<
            CertificateCertificatePolicyLifetimeActionTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        CertificateCertificatePolicyLifetimeActionAction.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        CertificateCertificatePolicyLifetimeActionTrigger.fromMap,
      ),
    );
  }
}
