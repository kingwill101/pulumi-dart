// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterBinaryAuthorization({
  /// Enable Binary Authorization for this cluster.
  required final pulumi.Input<bool> enabled,

  /// Mode of operation for Binary Authorization policy evaluation.
  required final pulumi.Input<String> evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'evaluationMode': evaluationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      evaluationMode: pulumi.decodeInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
