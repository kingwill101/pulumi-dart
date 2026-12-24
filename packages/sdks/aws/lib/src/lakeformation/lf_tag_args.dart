// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lakeformation_lf_tag_lf_tag_args_doc}
/// The set of arguments for LfTag.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_lf_tag_lf_tag_args_doc}
class const LfTagArgs({
  /// ID of the Data Catalog to create the tag in. If omitted, this defaults to the AWS Account ID.
  final pulumi.Input<String?>? catalogId,

  /// Key-name for the tag.
  required final pulumi.Input<String> key,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of possible values an attribute can take.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'key': key,
      'region': ?region,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
