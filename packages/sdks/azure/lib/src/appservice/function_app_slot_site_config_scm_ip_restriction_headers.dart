// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSlotSiteConfigScmIpRestrictionHeaders({
  /// A list of allowed Azure FrontDoor IDs in UUID notation with a maximum of 8.
  final pulumi.Input<List<String>?>? xAzureFdids,

  /// A list to allow the Azure FrontDoor health probe header. Only allowed value is "1".
  final pulumi.Input<String?>? xFdHealthProbe,

  /// A list of allowed 'X-Forwarded-For' IPs in CIDR notation with a maximum of 8
  final pulumi.Input<List<String>?>? xForwardedFors,

  /// A list of allowed 'X-Forwarded-Host' domains with a maximum of 8.
  final pulumi.Input<List<String>?>? xForwardedHosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'xAzureFdids': ?xAzureFdids,
      'xFdHealthProbe': ?xFdHealthProbe,
      'xForwardedFors': ?xForwardedFors,
      'xForwardedHosts': ?xForwardedHosts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      xAzureFdids: pulumi.decodeOptionalInput(
        map['xAzureFdids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      xFdHealthProbe: pulumi.decodeOptionalInput(
        map['xFdHealthProbe'],
        pulumi.decodeString,
      ),
      xForwardedFors: pulumi.decodeOptionalInput(
        map['xForwardedFors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      xForwardedHosts: pulumi.decodeOptionalInput(
        map['xForwardedHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
