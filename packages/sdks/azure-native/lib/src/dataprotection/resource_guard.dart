// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGuard({
  /// List of critical operations which are not protected by this resourceGuard
  final pulumi.Input<List<String>?>? vaultCriticalOperationExclusionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vaultCriticalOperationExclusionList':
          ?vaultCriticalOperationExclusionList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vaultCriticalOperationExclusionList: pulumi.decodeOptionalInput(
        map['vaultCriticalOperationExclusionList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
