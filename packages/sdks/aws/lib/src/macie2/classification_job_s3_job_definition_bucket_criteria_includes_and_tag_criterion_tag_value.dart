import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterionTagValue({
  /// Tag key.
  final pulumi.Input<String?>? key,

  /// Tag value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
