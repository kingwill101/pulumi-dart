// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Discovered entity light summary.
class const DiscoveredEntityLightSummaryResponse({
  /// Gets or sets the number of machines.
  required final pulumi.Input<int> numberOfMachines,

  /// Gets or sets the number of servers.
  required final pulumi.Input<int> numberOfServers,

  /// Gets or sets the number of web apps.
  required final pulumi.Input<int> numberOfWebApps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numberOfMachines': numberOfMachines,
      'numberOfServers': numberOfServers,
      'numberOfWebApps': numberOfWebApps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numberOfMachines: pulumi.decodeInput(
        map['numberOfMachines'],
        pulumi.decodeInt,
      ),
      numberOfServers: pulumi.decodeInput(
        map['numberOfServers'],
        pulumi.decodeInt,
      ),
      numberOfWebApps: pulumi.decodeInput(
        map['numberOfWebApps'],
        pulumi.decodeInt,
      ),
    );
  }
}
