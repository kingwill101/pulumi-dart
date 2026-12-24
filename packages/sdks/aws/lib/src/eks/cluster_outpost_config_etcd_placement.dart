// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOutpostConfigEtcdPlacement({
  /// Placement group spread level for etcd instances. Valid values: `host`, `rack`.
  final pulumi.Input<String?>? spreadLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'spreadLevel': ?spreadLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spreadLevel: pulumi.decodeOptionalInput(
        map['spreadLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
