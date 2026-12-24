// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_ftp_allowed_slot_args_doc}
/// The set of arguments for WebAppFtpAllowedSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_ftp_allowed_slot_args_doc}
class const WebAppFtpAllowedSlotArgs({
  /// &lt;code&gt;true&lt;/code&gt; to allow access to a publishing method; otherwise, &lt;code&gt;false&lt;/code&gt;.
  required final pulumi.Input<bool> allow,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': allow,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeInput(map['allow'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
