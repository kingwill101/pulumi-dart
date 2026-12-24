// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_osconfig_v1beta_get_guest_policy_args_doc}
/// Arguments for getGuestPolicy.
/// {@endtemplate}
/// {@macro pulumi_osconfig_v1beta_get_guest_policy_args_doc}
class const GetGuestPolicyArgs({
  required final pulumi.Input<String> guestPolicyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestPolicyId': guestPolicyId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestPolicyId: pulumi.decodeInput(
        map['guestPolicyId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
