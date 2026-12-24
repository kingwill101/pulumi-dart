// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class ResourceArgs {
  final pulumi.Input<bool?>? boolean;
  final pulumi.Input<double?>? float;
  final pulumi.Input<int?>? integer;
  final pulumi.Input<String?>? string_;

  /// Creates a new [ResourceArgs].
  /// [boolean] Optional.
  /// [float] Optional.
  /// [integer] Optional.
  /// [string_] Optional.
  new({
    pulumi.Input<bool?>? boolean,
    pulumi.Input<double?>? float,
    pulumi.Input<int?>? integer,
    pulumi.Input<String?>? string_,
  }) : boolean = boolean ?? pulumi.Input.fromValue(false), float = float ?? pulumi.Input.fromValue(0.5), integer = integer ?? pulumi.Input.fromValue(1), string_ = string_ ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolean': ?boolean,
      'float': ?float,
      'integer': ?integer,
      'string': ?string_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolean: pulumi.decodeOptionalInput(map['boolean'], pulumi.decodeBool),
      float: pulumi.decodeOptionalInput(map['float'], pulumi.decodeNumber),
      integer: pulumi.decodeOptionalInput(map['integer'], pulumi.decodeInt),
      string_: pulumi.decodeOptionalInput(map['string'], pulumi.decodeString),
    );
  }
}
