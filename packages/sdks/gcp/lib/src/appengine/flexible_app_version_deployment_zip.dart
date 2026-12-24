// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionDeploymentZip({
  /// files count
  final pulumi.Input<int?>? filesCount,

  /// Source URL
  required final pulumi.Input<String> sourceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filesCount': ?filesCount, 'sourceUrl': sourceUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesCount: pulumi.decodeOptionalInput(
        map['filesCount'],
        pulumi.decodeInt,
      ),
      sourceUrl: pulumi.decodeInput(map['sourceUrl'], pulumi.decodeString),
    );
  }
}
