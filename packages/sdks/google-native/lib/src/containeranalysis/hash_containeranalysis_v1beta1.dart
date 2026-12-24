// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash_type_containeranalysis_v1beta1.dart';

/// Container message for hash values.
class const HashContaineranalysisV1beta1({
  /// The type of hash that was performed.
  required final pulumi.Input<HashTypeContaineranalysisV1beta1> type,

  /// The hash value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          pulumi.Input.mapInputValue<HashTypeContaineranalysisV1beta1, String>(
            type,
            (value) => value.wireValue,
          ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumInput(
        map['type'],
        HashTypeContaineranalysisV1beta1.fromValue,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
