// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeCacheParametersCacheConfig({
  /// Optional. Flag indicating whether a CIFS change notification is enabled for the FlexCache volume.
  final pulumi.Input<bool?>? cifsChangeNotifyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cifsChangeNotifyEnabled': ?cifsChangeNotifyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cifsChangeNotifyEnabled: pulumi.decodeOptionalInput(
        map['cifsChangeNotifyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
