// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceModelAccessConfig({
  /// Specifies agreement to the model end-user license agreement (EULA). The value must be set to `true` in order to accept the EULA that this model requires. You are responsible for reviewing and complying with any applicable license terms and making sure they are acceptable for your use case before downloading or using a model.
  required final pulumi.Input<bool> acceptEula,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'acceptEula': acceptEula};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptEula: pulumi.decodeInput(map['acceptEula'], pulumi.decodeBool),
    );
  }
}
