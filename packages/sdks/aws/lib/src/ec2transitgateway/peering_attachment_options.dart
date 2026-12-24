// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PeeringAttachmentOptions({
  /// Indicates whether dynamic routing is enabled or disabled. Supports `enable` and `disable`. If not configured, the value is populated from the API.
  final pulumi.Input<String?>? dynamicRouting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dynamicRouting': ?dynamicRouting};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicRouting: pulumi.decodeOptionalInput(
        map['dynamicRouting'],
        pulumi.decodeString,
      ),
    );
  }
}
