// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesSharedStorage({
  /// The full name of the Shared Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accountName,

  /// The full name of Private Endpoint for the Shared Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateEndpointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'privateEndpointName': ?privateEndpointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeOptionalInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
    );
  }
}
