// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsPubsubSettings({
  /// Google Service Account Email.
  final pulumi.Input<String?>? googleServiceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleServiceAccountEmail': ?googleServiceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleServiceAccountEmail: pulumi.decodeOptionalInput(
        map['googleServiceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
