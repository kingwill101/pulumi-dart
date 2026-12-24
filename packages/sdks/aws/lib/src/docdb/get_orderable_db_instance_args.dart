// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_docdb_get_orderable_db_instance_get_orderable_db_instance_args_doc}
/// Arguments for getOrderableDbInstance.
/// {@endtemplate}
/// {@macro pulumi_docdb_get_orderable_db_instance_get_orderable_db_instance_args_doc}
class const GetOrderableDbInstanceArgs({
  /// DB engine. Default: `docdb`
  final pulumi.Input<String?>? engine,

  /// Version of the DB engine.
  final pulumi.Input<String?>? engineVersion,

  /// DB instance class. Examples of classes are `db.r5.12xlarge`, `db.r5.24xlarge`, `db.r5.2xlarge`, `db.r5.4xlarge`, `db.r5.large`, `db.r5.xlarge`, and `db.t3.medium`. (Conflicts with `preferredInstanceClasses`.)
  final pulumi.Input<String?>? instanceClass,

  /// License model. Default: `na`
  final pulumi.Input<String?>? licenseModel,

  /// Ordered list of preferred DocumentDB DB instance classes. The first match in this list will be returned. If no preferred matches are found and the original search returned more than one result, an error is returned. (Conflicts with `instanceClass`.)
  final pulumi.Input<List<String>?>? preferredInstanceClasses,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Enable to show only VPC.
  final pulumi.Input<bool?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'instanceClass': ?instanceClass,
      'licenseModel': ?licenseModel,
      'preferredInstanceClasses': ?preferredInstanceClasses,
      'region': ?region,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeOptionalInput(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      preferredInstanceClasses: pulumi.decodeOptionalInput(
        map['preferredInstanceClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpc: pulumi.decodeOptionalInput(map['vpc'], pulumi.decodeBool),
    );
  }
}
