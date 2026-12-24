import 'package:pulumi/pulumi.dart' as pulumi;

import 'detail.dart';

/// {@template pulumi_index_receiver_args_doc}
/// The set of arguments for Receiver.
/// {@endtemplate}
/// {@macro pulumi_index_receiver_args_doc}
class const ReceiverArgs({required final pulumi.Input<List<Detail>> details}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          pulumi.Input.mapInputValue<List<Detail>, List<Map<String, dynamic>>>(
            details,
            (value) => pulumi.Input.encodeList<Detail, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, Detail.fromMap),
      ),
    );
  }
}
