// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppSiteConfigScmIpRestrictionHeader({
  /// The list of Azure Front Door IDs.
  required final pulumi.Input<List<String>> xAzureFdids,

  /// Specifies if a Front Door Health Probe is expected.
  required final pulumi.Input<List<String>> xFdHealthProbes,

  /// The list of addresses for which matching is applied.
  required final pulumi.Input<List<String>> xForwardedFors,

  /// The list of Hosts for which matching will be applied.
  required final pulumi.Input<List<String>> xForwardedHosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'xAzureFdids': xAzureFdids,
      'xFdHealthProbes': xFdHealthProbes,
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
      xFdHealthProbes: pulumi.decodeInput(
        map['xFdHealthProbes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
