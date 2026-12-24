// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_certificate_policy_lifetime_action_action.dart';
import 'get_certificate_certificate_policy_lifetime_action_trigger.dart';

class const GetCertificateCertificatePolicyLifetimeAction({
  /// A `action` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicyLifetimeActionAction>
  >
  actions,

  /// A `trigger` block as defined below.
  required final pulumi.Input<
    List<GetCertificateCertificatePolicyLifetimeActionTrigger>
  >
  triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyLifetimeActionAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyLifetimeActionAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggers':
          pulumi.Input.mapInputValue<
            List<GetCertificateCertificatePolicyLifetimeActionTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyLifetimeActionTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyLifetimeActionAction.fromMap,
        ),
      ),
      triggers: pulumi.decodeInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyLifetimeActionTrigger.fromMap,
        ),
      ),
    );
  }
}
