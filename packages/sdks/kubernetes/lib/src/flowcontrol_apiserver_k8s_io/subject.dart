// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_subject.dart';
import 'service_account_subject.dart';
import 'user_subject.dart';

/// Subject matches the originator of a request, as identified by the request authentication system. There are three ways of matching an originator; by user, group, or service account.
class const Subject({
  /// `group` matches based on user group name.
  final pulumi.Input<GroupSubject?>? group,

  /// `kind` indicates which one of the other fields is non-empty. Required
  required final pulumi.Input<String> kind,

  /// `serviceAccount` matches ServiceAccounts.
  final pulumi.Input<ServiceAccountSubject?>? serviceAccount,

  /// `user` matches based on username.
  final pulumi.Input<UserSubject?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            GroupSubject,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'kind': kind,
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccountSubject,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            UserSubject,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        GroupSubject.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccountSubject.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(map['user'], UserSubject.fromMap),
    );
  }
}
