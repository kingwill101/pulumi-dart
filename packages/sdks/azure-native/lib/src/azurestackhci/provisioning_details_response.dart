// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_provision_profile_response.dart';
import 'user_details_response.dart';

/// Details for device provisioning.
class const ProvisioningDetailsResponse({
  /// Operating system profile.
  required final pulumi.Input<OsProvisionProfileResponse> osProfile,

  /// User configuration.
  final pulumi.Input<List<UserDetailsResponse>?>? userDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osProfile':
          pulumi.Input.mapInputValue<
            OsProvisionProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'userDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            userDetails,
            (value) =>
                pulumi.Input.encodeList<
                  UserDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OsProvisionProfileResponse.fromMap,
      ),
      userDetails: pulumi.decodeOptionalInput(
        map['userDetails'],
        (value) => pulumi.decodeObjectList(value, UserDetailsResponse.fromMap),
      ),
    );
  }
}
