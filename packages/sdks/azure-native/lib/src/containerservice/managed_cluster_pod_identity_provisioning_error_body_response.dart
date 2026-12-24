// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An error response from the pod identity provisioning.
class const ManagedClusterPodIdentityProvisioningErrorBodyResponse({
  /// An identifier for the error. Codes are invariant and are intended to be consumed programmatically.
  final pulumi.Input<String?>? code,

  /// A list of additional details about the error.
  final pulumi.Input<
    List<ManagedClusterPodIdentityProvisioningErrorBodyResponse>?
  >?
  details,

  /// A message describing the error, intended to be suitable for display in a user interface.
  final pulumi.Input<String?>? message,

  /// The target of the particular error. For example, the name of the property in error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterPodIdentityProvisioningErrorBodyResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterPodIdentityProvisioningErrorBodyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': ?message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterPodIdentityProvisioningErrorBodyResponse.fromMap,
        ),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
