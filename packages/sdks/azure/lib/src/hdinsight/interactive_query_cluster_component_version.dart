// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterComponentVersion({
  /// The version of Interactive Query which should be used for this HDInsight Interactive Query Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> interactiveHive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interactiveHive': interactiveHive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactiveHive: pulumi.decodeInput(
        map['interactiveHive'],
        pulumi.decodeString,
      ),
    );
  }
}
