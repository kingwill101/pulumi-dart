// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBinaryAuthorization({
  /// Enable Binary Authorization for this cluster. Deprecated in favor of `evaluationMode`.
  final pulumi.Input<bool?>? enabled,

  /// Mode of operation for Binary Authorization policy evaluation. Valid values are `DISABLED`
  /// and `PROJECT_SINGLETON_POLICY_ENFORCE`.
  final pulumi.Input<String?>? evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'evaluationMode': ?evaluationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      evaluationMode: pulumi.decodeOptionalInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
