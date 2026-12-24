// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SlotCustomHostnameBinding resources.
class const SlotCustomHostnameBindingState({
  /// The ID of the App Service Slot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServiceSlotId,

  /// Specifies the Custom Hostname to use for the App Service, example `www.example.com`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** A CNAME needs to be configured from this Hostname to the Azure Website - otherwise Azure will reject the Hostname Binding.
  final pulumi.Input<String?>? hostname,

  /// The SSL type. Possible values are `IpBasedEnabled` and `SniEnabled`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sslState,

  /// The SSL certificate thumbprint. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `thumbprint` must be specified when `sslState` is set.
  final pulumi.Input<String?>? thumbprint,

  /// The virtual IP address assigned to the hostname if IP based SSL is enabled.
  final pulumi.Input<String?>? virtualIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceSlotId': ?appServiceSlotId,
      'hostname': ?hostname,
      'sslState': ?sslState,
      'thumbprint': ?thumbprint,
      'virtualIp': ?virtualIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceSlotId: pulumi.decodeOptionalInput(
        map['appServiceSlotId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      sslState: pulumi.decodeOptionalInput(
        map['sslState'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      virtualIp: pulumi.decodeOptionalInput(
        map['virtualIp'],
        pulumi.decodeString,
      ),
    );
  }
}
