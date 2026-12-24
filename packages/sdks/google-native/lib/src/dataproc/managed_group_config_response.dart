// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the resources used to actively manage an instance group.
class const ManagedGroupConfigResponse({
  /// The name of the Instance Group Manager for this group.
  required final pulumi.Input<String> instanceGroupManagerName,

  /// The partial URI to the instance group manager for this group. E.g. projects/my-project/regions/us-central1/instanceGroupManagers/my-igm.
  required final pulumi.Input<String> instanceGroupManagerUri,

  /// The name of the Instance Template used for the Managed Instance Group.
  required final pulumi.Input<String> instanceTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceGroupManagerName': instanceGroupManagerName,
      'instanceGroupManagerUri': instanceGroupManagerUri,
      'instanceTemplateName': instanceTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceGroupManagerName: pulumi.decodeInput(
        map['instanceGroupManagerName'],
        pulumi.decodeString,
      ),
      instanceGroupManagerUri: pulumi.decodeInput(
        map['instanceGroupManagerUri'],
        pulumi.decodeString,
      ),
      instanceTemplateName: pulumi.decodeInput(
        map['instanceTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
