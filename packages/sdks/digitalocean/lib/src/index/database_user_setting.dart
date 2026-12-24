// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_user_setting_acl.dart';
import 'database_user_setting_opensearch_acl.dart';

class const DatabaseUserSetting({
  /// A set of ACLs (Access Control Lists) specifying permission on topics with a Kafka cluster. The properties of an individual ACL are described below:
  ///
  /// An individual ACL includes the following:
  final pulumi.Input<List<DatabaseUserSettingAcl>?>? acls,
  final pulumi.Input<List<DatabaseUserSettingOpensearchAcl>?>? opensearchAcls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseUserSettingAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseUserSettingAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'opensearchAcls':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseUserSettingOpensearchAcl>,
            List<Map<String, dynamic>>
          >(
            opensearchAcls,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseUserSettingOpensearchAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acls: pulumi.decodeOptionalInput(
        map['acls'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseUserSettingAcl.fromMap),
      ),
      opensearchAcls: pulumi.decodeOptionalInput(
        map['opensearchAcls'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseUserSettingOpensearchAcl.fromMap,
        ),
      ),
    );
  }
}
