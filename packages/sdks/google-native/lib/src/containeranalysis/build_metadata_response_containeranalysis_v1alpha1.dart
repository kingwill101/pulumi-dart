// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildMetadataResponseContaineranalysisV1alpha1({
  required final pulumi.Input<String> finishedOn,
  required final pulumi.Input<String> invocationId,
  required final pulumi.Input<String> startedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'finishedOn': finishedOn,
      'invocationId': invocationId,
      'startedOn': startedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finishedOn: pulumi.decodeInput(map['finishedOn'], pulumi.decodeString),
      invocationId: pulumi.decodeInput(
        map['invocationId'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
    );
  }
}
