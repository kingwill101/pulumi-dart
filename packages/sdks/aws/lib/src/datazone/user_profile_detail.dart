// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_detail_iam.dart';
import 'user_profile_detail_sso.dart';

class const UserProfileDetail({
  required final pulumi.Input<List<UserProfileDetailIam>> iams,
  required final pulumi.Input<List<UserProfileDetailSso>> ssos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iams':
          pulumi.Input.mapInputValue<
            List<UserProfileDetailIam>,
            List<Map<String, dynamic>>
          >(
            iams,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileDetailIam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ssos':
          pulumi.Input.mapInputValue<
            List<UserProfileDetailSso>,
            List<Map<String, dynamic>>
          >(
            ssos,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileDetailSso,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iams: pulumi.decodeInput(
        map['iams'],
        (value) => pulumi.decodeObjectList(value, UserProfileDetailIam.fromMap),
      ),
      ssos: pulumi.decodeInput(
        map['ssos'],
        (value) => pulumi.decodeObjectList(value, UserProfileDetailSso.fromMap),
      ),
    );
  }
}
