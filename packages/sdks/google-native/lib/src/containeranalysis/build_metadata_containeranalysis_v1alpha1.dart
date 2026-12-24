// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildMetadataContaineranalysisV1alpha1({
  final pulumi.Input<String?>? finishedOn,
  final pulumi.Input<String?>? invocationId,
  final pulumi.Input<String?>? startedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'finishedOn': ?finishedOn,
      'invocationId': ?invocationId,
      'startedOn': ?startedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finishedOn: pulumi.decodeOptionalInput(
        map['finishedOn'],
        pulumi.decodeString,
      ),
      invocationId: pulumi.decodeOptionalInput(
        map['invocationId'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
