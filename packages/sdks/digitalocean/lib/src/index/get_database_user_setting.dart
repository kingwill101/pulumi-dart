// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_user_setting_acl.dart';
import 'get_database_user_setting_opensearch_acl.dart';

class const GetDatabaseUserSetting({
  final pulumi.Input<List<GetDatabaseUserSettingAcl>?>? acls,
  final pulumi.Input<List<GetDatabaseUserSettingOpensearchAcl>?>?
  opensearchAcls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDatabaseUserSettingAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseUserSettingAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'opensearchAcls':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDatabaseUserSettingOpensearchAcl>,
            List<Map<String, dynamic>>
          >(
            opensearchAcls,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseUserSettingOpensearchAcl,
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
            pulumi.decodeObjectList(value, GetDatabaseUserSettingAcl.fromMap),
      ),
      opensearchAcls: pulumi.decodeOptionalInput(
        map['opensearchAcls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseUserSettingOpensearchAcl.fromMap,
        ),
      ),
    );
  }
}
