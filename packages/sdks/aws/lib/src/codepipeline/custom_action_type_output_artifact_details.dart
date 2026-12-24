// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomActionTypeOutputArtifactDetails({
  /// The maximum number of artifacts allowed for the action type. Min: 0, Max: 5
  required final pulumi.Input<int> maximumCount,

  /// The minimum number of artifacts allowed for the action type. Min: 0, Max: 5
  required final pulumi.Input<int> minimumCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumCount': maximumCount,
      'minimumCount': minimumCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumCount: pulumi.decodeInput(map['maximumCount'], pulumi.decodeInt),
      minimumCount: pulumi.decodeInput(map['minimumCount'], pulumi.decodeInt),
    );
  }
}
