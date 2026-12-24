// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectivityGroupItemlistEffectiveConnectivityConfigurationResponse({
  /// Group connectivity type.
  final pulumi.Input<String?>? groupConnectivity,

  /// Flag if global is supported.
  final pulumi.Input<String?>? isGlobal,

  /// Network group Id.
  final pulumi.Input<String?>? networkGroupId,

  /// Flag if need to use hub gateway.
  final pulumi.Input<String?>? useHubGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupConnectivity': ?groupConnectivity,
      'isGlobal': ?isGlobal,
      'networkGroupId': ?networkGroupId,
      'useHubGateway': ?useHubGateway,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupConnectivity: pulumi.decodeOptionalInput(
        map['groupConnectivity'],
        pulumi.decodeString,
      ),
      isGlobal: pulumi.decodeOptionalInput(
        map['isGlobal'],
        pulumi.decodeString,
      ),
      networkGroupId: pulumi.decodeOptionalInput(
        map['networkGroupId'],
        pulumi.decodeString,
      ),
      useHubGateway: pulumi.decodeOptionalInput(
        map['useHubGateway'],
        pulumi.decodeString,
      ),
    );
  }
}
