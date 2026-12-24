// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kendra_get_faq_get_faq_args_doc}
/// Arguments for getFaq.
/// {@endtemplate}
/// {@macro pulumi_kendra_get_faq_get_faq_args_doc}
class const GetFaqArgs({
  /// Identifier of the FAQ.
  required final pulumi.Input<String> faqId,

  /// Identifier of the index that contains the FAQ.
  required final pulumi.Input<String> indexId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Metadata that helps organize the FAQs you create.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'faqId': faqId,
      'indexId': indexId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      faqId: pulumi.decodeInput(map['faqId'], pulumi.decodeString),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
