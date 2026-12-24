import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_enum/index.dart' as pulumi_enum_index;

/// {@template pulumi_index_sink_args_doc}
/// The set of arguments for Sink.
/// {@endtemplate}
/// {@macro pulumi_index_sink_args_doc}
class const SinkArgs({
  final pulumi.Input<pulumi_enum_index.StringEnum?>? stringEnum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringEnum':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_enum_index.StringEnum,
            String
          >(stringEnum, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringEnum: pulumi.decodeEnumOptionalInput(
        map['stringEnum'],
        pulumi_enum_index.StringEnum.fromValue,
      ),
    );
  }
}
