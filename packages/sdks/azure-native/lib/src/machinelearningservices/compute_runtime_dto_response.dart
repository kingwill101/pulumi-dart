// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeRuntimeDtoResponse({
  final pulumi.Input<String?>? sparkRuntimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sparkRuntimeVersion': ?sparkRuntimeVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sparkRuntimeVersion: pulumi.decodeOptionalInput(
        map['sparkRuntimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
