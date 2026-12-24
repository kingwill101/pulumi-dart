// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mysql_flexible_database_flexible_database_args_doc}
/// The set of arguments for FlexibleDatabase.
/// {@endtemplate}
/// {@macro pulumi_mysql_flexible_database_flexible_database_args_doc}
class const FlexibleDatabaseArgs({
  /// Specifies the Charset for the MySQL Database, which needs [to be a valid MySQL Charset](https://dev.mysql.com/doc/refman/5.7/en/charset-charsets.html). Changing this forces a new resource to be created.
  required final pulumi.Input<String> charset,

  /// Specifies the Collation for the MySQL Database, which needs [to be a valid MySQL Collation](https://dev.mysql.com/doc/refman/5.7/en/charset-mysql.html). Changing this forces a new resource to be created.
  required final pulumi.Input<String> collation,

  /// Specifies the name of the MySQL Database, which needs [to be a valid MySQL identifier](https://dev.mysql.com/doc/refman/5.7/en/identifiers.html). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the MySQL Server exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the MySQL Flexible Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': charset,
      'collation': collation,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeInput(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
