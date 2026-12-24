// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStandardSiteConfigScmIpRestrictionHeaders({
  /// A list of allowed Azure FrontDoor IDs in UUID notation.
  required final pulumi.Input<List<String>> xAzureFdids,

  /// A list to allow the Azure FrontDoor health probe header.
  required final pulumi.Input<String> xFdHealthProbe,

  /// A list of allowed 'X-Forwarded-For' IPs in CIDR notation.
  required final pulumi.Input<List<String>> xForwardedFors,

  /// A list of allowed 'X-Forwarded-Host' domains.
  required final pulumi.Input<List<String>> xForwardedHosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'xAzureFdids': xAzureFdids,
      'xFdHealthProbe': xFdHealthProbe,
      'xForwardedFors': xForwardedFors,
      'xForwardedHosts': xForwardedHosts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      xAzureFdids: pulumi.decodeInput(
        map['xAzureFdids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      xFdHealthProbe: pulumi.decodeInput(
        map['xFdHealthProbe'],
        pulumi.decodeString,
      ),
      xForwardedFors: pulumi.decodeInput(
        map['xForwardedFors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      xForwardedHosts: pulumi.decodeInput(
        map['xForwardedHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
