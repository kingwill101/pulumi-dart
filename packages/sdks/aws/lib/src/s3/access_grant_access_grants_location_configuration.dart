// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessGrantAccessGrantsLocationConfiguration({
  /// Sub-prefix.
  final pulumi.Input<String?>? s3SubPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3SubPrefix': ?s3SubPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3SubPrefix: pulumi.decodeOptionalInput(
        map['s3SubPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
