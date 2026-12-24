import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_invoke_map_args_doc}
/// Arguments for invokeMap.
/// {@endtemplate}
/// {@macro pulumi_index_invoke_map_args_doc}
class const InvokeMapArgs({required final pulumi.Input<String> value}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(value: pulumi.decodeInput(map['value'], pulumi.decodeString));
  }
}
