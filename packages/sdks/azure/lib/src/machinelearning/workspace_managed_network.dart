// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceManagedNetwork({
  /// The isolation mode of the Machine Learning Workspace. Possible values are `Disabled`, `AllowOnlyApprovedOutbound`, and `AllowInternetOutbound`.
  final pulumi.Input<String?>? isolationMode,

  /// Set to trigger the provisioning of the managed VNet with the default options when creating a Machine Learning Workspace with the managed VNet enabled. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? provisionOnCreationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isolationMode': ?isolationMode,
      'provisionOnCreationEnabled': ?provisionOnCreationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolationMode: pulumi.decodeOptionalInput(
        map['isolationMode'],
        pulumi.decodeString,
      ),
      provisionOnCreationEnabled: pulumi.decodeOptionalInput(
        map['provisionOnCreationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
