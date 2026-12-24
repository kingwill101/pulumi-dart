// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineModelToUploadContainerSpecGrpcPort({
  /// The number of the port on the container.
  required final pulumi.Input<int> containerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerPort': containerPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
    );
  }
}
