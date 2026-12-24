// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecPackageSpec({
  /// Optional. The Cloud Storage URI of the dependency files in tar.gz
  /// format.
  final pulumi.Input<String?>? dependencyFilesGcsUri,

  /// Optional. The Cloud Storage URI of the pickled python object.
  final pulumi.Input<String?>? pickleObjectGcsUri,

  /// Optional. The Python version. Currently support 3.8, 3.9, 3.10,
  /// 3.11, 3.12, 3.13. If not specified, default value is 3.10.
  final pulumi.Input<String?>? pythonVersion,

  /// Optional. The Cloud Storage URI of the requirements.txtfile
  final pulumi.Input<String?>? requirementsGcsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencyFilesGcsUri': ?dependencyFilesGcsUri,
      'pickleObjectGcsUri': ?pickleObjectGcsUri,
      'pythonVersion': ?pythonVersion,
      'requirementsGcsUri': ?requirementsGcsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencyFilesGcsUri: pulumi.decodeOptionalInput(
        map['dependencyFilesGcsUri'],
        pulumi.decodeString,
      ),
      pickleObjectGcsUri: pulumi.decodeOptionalInput(
        map['pickleObjectGcsUri'],
        pulumi.decodeString,
      ),
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      requirementsGcsUri: pulumi.decodeOptionalInput(
        map['requirementsGcsUri'],
        pulumi.decodeString,
      ),
    );
  }
}
