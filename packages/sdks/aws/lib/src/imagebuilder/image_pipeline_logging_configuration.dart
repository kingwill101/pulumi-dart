// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImagePipelineLoggingConfiguration({
  /// Name of the CloudWatch Log Group to send image logs to.
  final pulumi.Input<String?>? imageLogGroupName,

  /// Name of the CloudWatch Log Group to send pipeline logs to.
  final pulumi.Input<String?>? pipelineLogGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageLogGroupName': ?imageLogGroupName,
      'pipelineLogGroupName': ?pipelineLogGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageLogGroupName: pulumi.decodeOptionalInput(
        map['imageLogGroupName'],
        pulumi.decodeString,
      ),
      pipelineLogGroupName: pulumi.decodeOptionalInput(
        map['pipelineLogGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
