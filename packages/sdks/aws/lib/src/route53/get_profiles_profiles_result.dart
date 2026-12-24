// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_profiles_profiles_profile.dart';

/// Result data returned by getProfilesProfiles.
class const GetProfilesProfilesResult({
  /// List of Profiles.
  final List<GetProfilesProfilesProfile>? profiles,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profiles': ?switch (profiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProfilesProfilesProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profiles: pulumi.decodeOptional(
        map['profiles'],
        (value) =>
            pulumi.decodeObjectList(value, GetProfilesProfilesProfile.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
