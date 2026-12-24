// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_provision_profile.dart';
import 'user_details.dart';

/// Details for device provisioning.
class const ProvisioningDetails({
  /// Operating system profile.
  required final pulumi.Input<OsProvisionProfile> osProfile,

  /// User configuration.
  final pulumi.Input<List<UserDetails>?>? userDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osProfile':
          pulumi.Input.mapInputValue<OsProvisionProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'userDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserDetails>,
            List<Map<String, dynamic>>
          >(
            userDetails,
            (value) =>
                pulumi.Input.encodeList<UserDetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OsProvisionProfile.fromMap,
      ),
      userDetails: pulumi.decodeOptionalInput(
        map['userDetails'],
        (value) => pulumi.decodeObjectList(value, UserDetails.fromMap),
      ),
    );
  }
}
