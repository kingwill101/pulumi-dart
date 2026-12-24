// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Protection profile custom data details.
class const PolicyPropertiesResponse({
  /// The FriendlyName.
  final pulumi.Input<String?>? friendlyName,

  /// The ReplicationChannelSetting.
  final pulumi.Input<dynamic>? providerSpecificDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': ?friendlyName,
      'providerSpecificDetails': ?providerSpecificDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
    );
  }
}
