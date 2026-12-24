// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotSiteConfigScmIpRestrictionHeaders({
  /// Specifies a list of Azure Front Door IDs.
  final pulumi.Input<List<String>?>? xAzureFdids,

  /// Specifies if a Front Door Health Probe should be expected. The only possible value is `1`.
  final pulumi.Input<String?>? xFdHealthProbe,

  /// Specifies a list of addresses for which matching should be applied. Omitting this value means allow any.
  final pulumi.Input<List<String>?>? xForwardedFors,

  /// Specifies a list of Hosts for which matching should be applied.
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
