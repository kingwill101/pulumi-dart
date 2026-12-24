// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the resources used to actively manage an instance group.
class const ManagedGroupConfigResponseDataprocV1beta2({
  /// The name of the Instance Group Manager for this group.
  required final pulumi.Input<String> instanceGroupManagerName,

  /// The name of the Instance Template used for the Managed Instance Group.
  required final pulumi.Input<String> instanceTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceGroupManagerName': instanceGroupManagerName,
      'instanceTemplateName': instanceTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceGroupManagerName: pulumi.decodeInput(
        map['instanceGroupManagerName'],
        pulumi.decodeString,
      ),
      instanceTemplateName: pulumi.decodeInput(
        map['instanceTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
