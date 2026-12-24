import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry.dart';

/// {@template pulumi_cool_module_some_data_args_doc}
/// Arguments for someData.
/// {@endtemplate}
/// {@macro pulumi_cool_module_some_data_args_doc}
class const SomeDataArgs({
  required final pulumi.Input<List<Entry>> nested,
  required final pulumi.Input<String> theInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nested':
          pulumi.Input.mapInputValue<List<Entry>, List<Map<String, dynamic>>>(
            nested,
            (value) => pulumi.Input.encodeList<Entry, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'the_input': theInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nested: pulumi.decodeInput(
        map['nested'],
        (value) => pulumi.decodeObjectList(value, Entry.fromMap),
      ),
      theInput: pulumi.decodeInput(map['the_input'], pulumi.decodeString),
    );
  }
}
