// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabasesDatabase({
  /// The charset value. See MySQL's
  /// [Supported Character Sets and Collations](https://dev.mysql.com/doc/refman/5.7/en/charset-charsets.html)
  /// and Postgres' [Character Set Support](https://www.postgresql.org/docs/9.6/static/multibyte.html)
  /// for more details and supported values. Postgres databases only support
  /// a value of 'UTF8' at creation time.
  required final pulumi.Input<String> charset,

  /// The collation value. See MySQL's
  /// [Supported Character Sets and Collations](https://dev.mysql.com/doc/refman/5.7/en/charset-charsets.html)
  /// and Postgres' [Collation Support](https://www.postgresql.org/docs/9.6/static/collation.html)
  /// for more details and supported values. Postgres databases only support
  /// a value of 'en_US.UTF8' at creation time.
  required final pulumi.Input<String> collation,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// The name of the Cloud SQL database instance in which the database belongs.
  required final pulumi.Input<String> instance,

  /// The name of the database in the Cloud SQL instance.
  /// This does not include the project ID or instance name.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the instance belongs.
  ///
  /// &gt; **Note** This datasource performs client-side sorting to provide consistent ordering of the databases.
  required final pulumi.Input<String> project,
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': charset,
      'collation': collation,
      'deletionPolicy': deletionPolicy,
      'instance': instance,
      'name': name,
      'project': project,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeInput(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
