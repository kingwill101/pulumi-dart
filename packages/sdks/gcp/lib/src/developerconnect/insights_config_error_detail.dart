// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigErrorDetail({
  /// (Output)
  /// A message with details about the error.
  final pulumi.Input<String?>? detailMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detailMessage': ?detailMessage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailMessage: pulumi.decodeOptionalInput(
        map['detailMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
