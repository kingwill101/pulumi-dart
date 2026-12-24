// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_slot_custom_hostname_binding_slot_custom_hostname_binding_args_doc}
/// The set of arguments for SlotCustomHostnameBinding.
/// {@endtemplate}
/// {@macro pulumi_appservice_slot_custom_hostname_binding_slot_custom_hostname_binding_args_doc}
class const SlotCustomHostnameBindingArgs({
  /// The ID of the App Service Slot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServiceSlotId,

  /// Specifies the Custom Hostname to use for the App Service, example `www.example.com`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** A CNAME needs to be configured from this Hostname to the Azure Website - otherwise Azure will reject the Hostname Binding.
  required final pulumi.Input<String> hostname,

  /// The SSL type. Possible values are `IpBasedEnabled` and `SniEnabled`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sslState,

  /// The SSL certificate thumbprint. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `thumbprint` must be specified when `sslState` is set.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceSlotId': appServiceSlotId,
      'hostname': hostname,
      'sslState': ?sslState,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceSlotId: pulumi.decodeInput(
        map['appServiceSlotId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      sslState: pulumi.decodeOptionalInput(
        map['sslState'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
