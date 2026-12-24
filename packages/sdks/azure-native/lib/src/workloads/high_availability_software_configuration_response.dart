// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the HA software configuration.
class const HighAvailabilitySoftwareConfigurationResponse({
  /// The fencing client id.
  required final pulumi.Input<String> fencingClientId,

  /// The fencing client id secret/password. The secret should never expire. This will be used pacemaker to start/stop the cluster VMs.
  required final pulumi.Input<String> fencingClientPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fencingClientId': fencingClientId,
      'fencingClientPassword': fencingClientPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fencingClientId: pulumi.decodeInput(
        map['fencingClientId'],
        pulumi.decodeString,
      ),
      fencingClientPassword: pulumi.decodeInput(
        map['fencingClientPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
