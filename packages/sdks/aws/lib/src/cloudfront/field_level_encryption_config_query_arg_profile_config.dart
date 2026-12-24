// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_config_query_arg_profile_config_query_arg_profiles.dart';

class const FieldLevelEncryptionConfigQueryArgProfileConfig({
  /// Flag to set if you want a request to be forwarded to the origin even if the profile specified by the field-level encryption query argument, fle-profile, is unknown.
  required final pulumi.Input<bool> forwardWhenQueryArgProfileIsUnknown,

  /// Object that contains an attribute `items` that contains the list ofrofiles specified for query argument-profile mapping for field-level encryption. see Query Arg Profile.
  final pulumi.Input<
    FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfiles?
  >?
  queryArgProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardWhenQueryArgProfileIsUnknown':
          forwardWhenQueryArgProfileIsUnknown,
      'queryArgProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfiles,
            Map<String, dynamic>
          >(queryArgProfiles, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardWhenQueryArgProfileIsUnknown: pulumi.decodeInput(
        map['forwardWhenQueryArgProfileIsUnknown'],
        pulumi.decodeBool,
      ),
      queryArgProfiles: pulumi.decodeOptionalObjectInput(
        map['queryArgProfiles'],
        FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfiles.fromMap,
      ),
    );
  }
}
