// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The debug setting.
class const DeploymentStacksDebugSettingResponse({
  /// Specifies the type of information to log for debugging. The permitted values are none, requestContent, responseContent, or both requestContent and responseContent separated by a comma. The default is none. When setting this value, carefully consider the type of information that is being passed in during deployment. By logging information about the request or response, sensitive data that is retrieved through the deployment operations could potentially be exposed.
  final pulumi.Input<String?>? detailLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detailLevel': ?detailLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailLevel: pulumi.decodeOptionalInput(
        map['detailLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
