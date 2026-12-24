// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendServiceUsedByComputeBeta({
  final pulumi.Input<String?>? reference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reference': ?reference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
    );
  }
}
