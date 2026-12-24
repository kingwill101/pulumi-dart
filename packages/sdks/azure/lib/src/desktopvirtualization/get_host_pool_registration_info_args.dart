// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_host_pool_registration_info_get_host_pool_registration_info_args_doc}
/// The set of arguments for GetHostPoolRegistrationInfo.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_host_pool_registration_info_get_host_pool_registration_info_args_doc}
class const GetHostPoolRegistrationInfoArgs({
  /// A valid `RFC3339Time` for the expiration of the token..
  required final pulumi.Input<String> expirationDate,

  /// The ID of the Virtual Desktop Host Pool to link the Registration Info to. Changing this forces a new Registration Info resource to be created. Only a single virtualDesktopHostPoolRegistrationInfo resource should be associated with a given hostpool. Assigning multiple resources will produce inconsistent results.
  required final pulumi.Input<String> hostpoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'hostpoolId': hostpoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      hostpoolId: pulumi.decodeInput(map['hostpoolId'], pulumi.decodeString),
    );
  }
}
