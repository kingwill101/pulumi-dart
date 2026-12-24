// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_app_mysql_association_spring_cloud_app_mysql_association_args_doc}
/// The set of arguments for SpringCloudAppMysqlAssociation.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_app_mysql_association_spring_cloud_app_mysql_association_args_doc}
class const SpringCloudAppMysqlAssociationArgs({
  /// Specifies the name of the MySQL Database which the Spring Cloud App should be associated with.
  required final pulumi.Input<String> databaseName,

  /// Specifies the ID of the MySQL Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> mysqlServerId,

  /// Specifies the name of the Spring Cloud Application Association. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the password which should be used when connecting to the MySQL Database from the Spring Cloud App.
  required final pulumi.Input<String> password,

  /// Specifies the ID of the Spring Cloud Application where this Association is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudAppId,

  /// Specifies the username which should be used when connecting to the MySQL Database from the Spring Cloud App.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'mysqlServerId': mysqlServerId,
      'name': ?name,
      'password': password,
      'springCloudAppId': springCloudAppId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      mysqlServerId: pulumi.decodeInput(
        map['mysqlServerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
