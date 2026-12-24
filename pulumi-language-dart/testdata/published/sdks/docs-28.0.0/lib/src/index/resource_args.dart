import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_enum/index.dart' as pulumi_enum_index;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  /// External enum value from StringEnum.
  required final pulumi.Input<pulumi_enum_index.StringEnum> externalEnum,

  /// Will be used to set in_ and out.
  required final pulumi.Input<bool> in_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalEnum':
          pulumi.Input.mapInputValue<pulumi_enum_index.StringEnum, String>(
            externalEnum,
            (value) => value.wireValue,
          ),
      'in': in_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalEnum: pulumi.decodeEnumInput(
        map['externalEnum'],
        pulumi_enum_index.StringEnum.fromValue,
      ),
      in_: pulumi.decodeInput(map['in'], pulumi.decodeBool),
    );
  }
}
