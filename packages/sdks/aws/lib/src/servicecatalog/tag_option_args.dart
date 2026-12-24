// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_tag_option_tag_option_args_doc}
/// The set of arguments for TagOption.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_tag_option_tag_option_args_doc}
class const TagOptionArgs({
  /// Whether tag option is active. Default is `true`.
  final pulumi.Input<bool?>? active,

  /// Tag option key.
  required final pulumi.Input<String> key,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tag option value.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'key': key,
      'region': ?region,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
